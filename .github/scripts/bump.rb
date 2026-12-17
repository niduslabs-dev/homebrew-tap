# Moves every cask and formula to its repo's latest GitHub release.
#
# A file is picked up from Casks/ or Formula/ with no config. Each `url` must be a GitHub release
# asset under a `v<version>` tag, followed by its own `sha256` (a formula can have several pairs,
# one per os and arch). A cask's `sha256` may come before its single `url`.
#
# The version is either a `version "x"` line with `#{version}` in the urls, or, for a formula
# (where Homebrew calls that line redundant), written out in the urls.
#
# Writes nothing unless every asset of the new release downloads.
require "digest"
require "json"
require "open3"

TIMEOUT = "120"
URL = /^\s*url "(https:\/\/github\.com\/([^\/"]+\/[^\/"]+)\/releases\/download\/v\#\{version\}\/[^"]+)"/
SHA = /sha256 "\h{64}"/

def run(*cmd)
  out, status = Open3.capture2(*cmd, binmode: true)
  abort "failed: #{cmd.join(" ")}" unless status.success?
  out
end

Dir.glob("{Casks,Formula}/**/*.rb").sort.each do |path|
  text = File.read(path)
  current = text[/^\s*version "([^"]+)"/, 1]
  literal = current.nil?
  if literal
    current = text[%r{/releases/download/v(\d+(?:\.\d+)*)/}, 1] or abort "#{path}: no version"
    text = text.gsub(/^\s*url .*$/) { |line| line.gsub(current, '#{version}') }
  end
  urls = text.scan(URL)
  abort "#{path}: no release url" if urls.empty?
  abort "#{path}: urls from more than one repo" if urls.map(&:last).uniq.size != 1
  abort "#{path}: urls and sha256s don't pair up" if text.scan(SHA).size != urls.size
  repo = urls.first.last

  tag = JSON.parse(run("gh", "api", "repos/#{repo}/releases/latest")).fetch("tag_name")
  latest = tag[/\Av(\d+(?:\.\d+)*)\z/, 1] or abort "#{path}: unexpected tag #{tag.inspect}"
  if Gem::Version.new(latest) <= Gem::Version.new(current)
    puts "#{path}: #{current} is current"
    next
  end

  shas = urls.map do |template, _|
    url = template.gsub('#{version}', latest)
    Digest::SHA256.hexdigest(run("curl", "-fsSL", "--retry", "3", "--max-time", TIMEOUT, url))
  end
  updated = text.sub(/^(\s*version )"[^"]+"/) { "#{$1}\"#{latest}\"" }
  updated = updated.gsub(SHA) { "sha256 \"#{shas.shift}\"" }
  updated = updated.gsub(/^\s*url .*$/) { |line| line.gsub('#{version}', latest) } if literal
  File.write(path, updated)
  puts "#{path}: #{current} -> #{latest}"
end
