#!/usr/bin/env ruby
# Fills the tables in README.md from the casks and formulas. Changes nothing if they're up to date.
HIDDEN = %w[aerospace].freeze # Still installable, but replaced by panekiller.

def table(dir)
  rows = Dir["#{dir}/*.rb"].sort.filter_map do |file|
    name = File.basename(file, ".rb")
    next if HIDDEN.include?(name)

    version, desc, homepage = %w[version desc homepage].map { |key| File.read(file)[/^  #{key} "([^"]+)"$/, 1] || abort("#{file} has no #{key}") }
    "| [#{name}](#{homepage.chomp("/")}) | #{version} | #{desc} |"
  end
  ["| Name | Version | |", "| --- | --- | --- |", *rows].join("\n")
end

readme = File.read("README.md")
%w[Casks Formula].each do |dir|
  readme.sub!(/(<!-- #{dir} -->\n).*?(\n<!-- end -->)/m) { "#{$1}#{table(dir)}#{$2}" } || abort("README.md has no place for #{dir}")
end
File.write("README.md", readme)
