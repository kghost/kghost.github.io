#! /usr/bin/make

all: _sites

_sites:
	jekyll build

_sites_safe:
	jekyll build --safe

publish: _sites_safe
	rsync --delete -ae ssh _site/ kghost.info:/srv/www/jekyll

.PHONY: all _sites _sites_safe
