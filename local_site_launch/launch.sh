#!/bin/bash
# Build the site locally and serve it at http://localhost:4000
cd "$(dirname "$0")/.." || exit 1

export PATH="/opt/homebrew/opt/ruby@3.3/bin:$PATH"
export BUNDLE_GEMFILE="$PWD/local_site_launch/Gemfile"
export BUNDLE_PATH="$PWD/local_site_launch/vendor"

bundle install --quiet && bundle exec jekyll serve --livereload
