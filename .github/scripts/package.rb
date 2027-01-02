#!/usr/bin/env ruby
# What to sign, and where the casks and formulas get it from. The packages are in .github/signing/packages.json.
#
#   package.rb check                     prints the packages that have a new version or don't point to a signed one, as JSON
#   package.rb get NAME VERSION DIR      downloads the package's own files for macOS and checks them
#   package.rb point NAME VERSION DIR    points the cask or formula to the signed files in DIR
require "digest"
require "json"
require "open3"

TAP = ENV.fetch("GITHUB_REPOSITORY", "grievouz/homebrew-tap")
PACKAGES = JSON.parse(File.read(".github/signing/packages.json")).to_h { |p| [File.basename(p["file"], ".rb"), { "tag" => "v{version}" }.merge(p)] }

def gh(*args)
  out, status = Open3.capture2("gh", *args)
  status.success? ? out : abort("gh #{args.join(" ")} failed")
end

def fill(template, version, arch = nil) = template.gsub("{version}", version).gsub("{arch}", arch.to_s)

# The names of the package's own files, by the kind of Mac.
def assets(package, version) = (package["arch"] || { "any" => nil }).transform_values { |arch| fill(package["asset"], version, arch) }

# Disk images come out as zips.
def signed(asset) = asset.sub(/\.dmg\z/, ".zip")

def digests(package, version)
  release = JSON.parse(gh("api", "repos/#{package["repo"]}/releases/tags/#{fill(package["tag"], version)}"))
  release["assets"].to_h { |a| [a["name"], a["digest"].to_s.delete_prefix("sha256:")] }
end

def check
  signed = gh("api", "--paginate", "repos/#{TAP}/releases", "--jq", ".[].tag_name").split
  PACKAGES.filter_map do |name, package|
    tag = gh("api", "repos/#{package["repo"]}/releases/latest", "--jq", ".tag_name").strip
    version = tag[/\A#{Regexp.escape(package["tag"]).sub("\\{version\\}", "(\\d+(?:\\.\\d+)+)")}\z/, 1] || abort("#{name} has an unexpected tag #{tag}")
    text = File.read(package["file"])
    done = signed.include?("#{name}-#{version}")
    next warn("#{name} #{version}: fine") if done && text.include?(%(  version "#{version}")) && text.include?("github.com/#{TAP}/releases/download/#{name}-")

    warn("#{name} #{version}: #{done ? "signed, but #{package["file"]} doesn't use it" : "new"}")
    { name:, version:, repo: package["repo"], tag:, entitlements: package["entitlements"].to_s, signed: done }
  end
end

def get(name, version, dir)
  package = PACKAGES.fetch(name)
  expected = digests(package, version)
  assets(package, version).each_value do |asset|
    gh("release", "download", fill(package["tag"], version), "-R", package["repo"], "-p", asset, "-D", dir)
    actual = Digest::SHA256.file("#{dir}/#{asset}").hexdigest
    abort("#{asset} has the wrong checksum") if actual != expected.fetch(asset)
  end
end

def point(name, version, dir)
  package = PACKAGES.fetch(name)
  ours = "https://github.com/#{TAP}/releases/download/#{name}-\#{version}/"
  shas = assets(package, version).transform_values { |asset| Digest::SHA256.file("#{dir}/#{signed(asset)}").hexdigest }
  change = ->(text, pattern, &new) { text.sub!(pattern, &new) || abort("#{package["file"]} has no #{pattern.inspect}") }
  text = File.read(package["file"])
  change.(text, /^  version "[^"]+"$/) { %(  version "#{version}") }
  if package["file"].start_with?("Casks/")
    change.(text, /^  url "[^"]+"$/) { %(  url "#{ours}#{signed(package["asset"]).gsub("{version}", "\#{version}").gsub("{arch}", "\#{arch}")}") }
    if package["arch"]
      shas.each { |arch, sha| change.(text, /\b#{arch}:(\s+)"\h{64}"/) { %(#{arch}:#{$1}"#{sha}") } }
    else
      change.(text, /^  sha256 "\h{64}"$/) { %(  sha256 "#{shas["any"]}") }
    end
  else
    # Each file has its own url, followed by its checksum. Those for Linux stay where they are.
    theirs = "https://github.com/#{package["repo"]}/releases/download/#{package["tag"].sub("{version}", "\#{version}")}/"
    mac = assets(package, version).to_h { |arch, asset| [asset, shas[arch]] }
    others = digests(package, version)
    change.(text, /url "/) { $& }
    text.gsub!(%r{url "[^"]+/([^"/]+)"(\s+)sha256 "\h{64}"}) { %(url "#{mac[$1] ? ours : theirs}#{$1}"#{$2}sha256 "#{mac[$1] || others.fetch($1)}") }
    abort("#{package["file"]} doesn't use every signed file") unless shas.values.all? { |sha| text.include?(sha) }
  end
  File.write(package["file"], text)
end

case ARGV
in ["check"] then puts JSON.generate(check)
in ["get", name, version, dir] then get(name, version, dir)
in ["point", name, version, dir] then point(name, version, dir)
end
