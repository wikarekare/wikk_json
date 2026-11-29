#!/usr/bin/env rv run ruby
# -*- ruby -*-

# Hack to add back in has_rdoc until Hoe stops calling it.
# It got deprecated in Ruby 4.0, being obsolete for years
class Gem::Specification
  def has_rdoc=(val); end
end
# hoe-yard is still calling exists?
unless File.respond_to?(:exists?)
  File.singleton_class.alias_method :exists?, :exist?
end
require 'hoe'
Hoe.plugin :yard

Hoe.spec 'wikk_json' do
  self.version = "0.1.5"   # Now have to include version here
  self.readme_file = 'README.md'
  self.developer( 'Rob Burrowes', 'rob@wikarekare.org')
  self.homepage = 'https://github.com/wikarekare/wikk_json'
  remote_rdoc_dir = '' # Release to root

  self.yard_title = 'wikk_json'
  self.yard_options = [ '--markup', 'markdown', '--protected' ]

  self.dependency 'json', '~> 1.2.1'
end

# Validate manfest.txt
# rake check_manifest

# Local checking. Creates pkg/
# rake gem

# create doc/
# rake docs

# Copy up to rubygem.org
# rake release VERSION=1.0.1
