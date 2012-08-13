# -*- Ruby -*-
# -*- encoding: utf-8 -*-

@thismod = 'odsreader'
require 'rake'
require 'rubygems' unless Object.const_defined?(:Gem)
require File.dirname(__FILE__) + "/lib/#{@thismod}/version" unless Object.const_defined?(:"#{@thismod.capitalize}")

Gem::Specification.new do |spec|
  spec.authors      = ['Wybo Dekker']
  spec.description  = 'see README'
  spec.email        = 'wybo@dekkerdocumenten.nl'
  spec.files 	    = [ "README",
     			"Rakefile",
     			"lib/nokogiri_ext.rb",
     			"lib/odsreader.rb",
     			"test/cook.ods",
     			"test/ods_test.rb",
     			"odsreader.gemspec"
  		      ]
  spec.homepage     = "http://www.dekkerdocumenten.nl/#{@thismod}"
  spec.name         = @thismod
  spec.licenses     = ['Ruby', 'GPL2']
  spec.platform     = Gem::Platform::RUBY
  spec.require_path = 'lib'
  spec.required_ruby_version = '>= 1.9.3'
  spec.summary      = 'Report generator for ring tests for non-duplicate samples'
  spec.summary	    = 'Use OpenOffice SpreadSheet document via ruby - derived from yalab-ruby-ods'
  spec.version      = eval("#{@thismod.capitalize}::VERSION")
  spec.has_rdoc     = true
  spec.extra_rdoc_files = 'README'
  spec.test_files = [ "test/ods_test.rb" ]

  # Make the readme file the start page for the generated html
  spec.rdoc_options += %w(--main README)
  spec.rdoc_options += ['--title', "#{@thismod} #{spec.version} Documentation"]

  if spec.respond_to? :specification_version then
    current_version = Gem::Specification::CURRENT_SPECIFICATION_VERSION
    spec.specification_version = 3

    if Gem::Version.new(Gem::RubyGemsVersion) >= Gem::Version.new('1.2.0') then
      spec.add_runtime_dependency(%q<nokogiri>, [">= 1.4.0"])
      spec.add_runtime_dependency(%q<rubyzip>, [">= 0.9.1"])
    else
      spec.add_dependency(%q<nokogiri>, [">= 1.4.0"])
      spec.add_dependency(%q<rubyzip>, [">= 0.9.1"])
    end
  else
    spec.add_dependency(%q<nokogiri>, [">= 1.4.0"])
    spec.add_dependency(%q<rubyzip>, [">= 0.9.1"])
  end
end

#$Id$
