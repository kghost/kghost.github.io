#! /usr/bin/make

SOURCE=$(wildcard source/*.asciidoc)

all: _sites

_posts/stamp:
	mkdir -p _posts
	touch _posts/stamp

_posts/%.html: source/%.asciidoc _posts/stamp
	asciidoc -b blogger -o "$@" "$<"

_sites: $(patsubst source/%.asciidoc,_posts/%.html,$(SOURCE))
	jekyll build

_sites_safe: $(patsubst source/%.asciidoc,_posts/%.html,$(SOURCE))
	jekyll build --safe

publish: _sites_safe
	rsync --delete -ae ssh _site/ kghost.info:/srv/www/jekyll

# Publish the locally built site to the gh-pages branch.
# GitHub Pages source: "Deploy from a branch" -> gh-pages / (root).
DEPLOY_DIR=.deploy
deploy: _sites_safe
	rm -rf $(DEPLOY_DIR); git worktree prune
	if git ls-remote --exit-code --heads origin gh-pages >/dev/null; then \
		git fetch origin gh-pages && \
		git worktree add -B gh-pages $(DEPLOY_DIR) origin/gh-pages; \
	else \
		git worktree add --detach $(DEPLOY_DIR) && \
		git -C $(DEPLOY_DIR) checkout --orphan gh-pages; \
	fi
	git -C $(DEPLOY_DIR) rm -rfq --ignore-unmatch .
	rsync -a --exclude .git _site/ $(DEPLOY_DIR)/
	touch $(DEPLOY_DIR)/.nojekyll
	git -C $(DEPLOY_DIR) add -A
	git -C $(DEPLOY_DIR) commit -qm "Deploy $$(git rev-parse --short HEAD)" || echo "Nothing to deploy"
	git -C $(DEPLOY_DIR) push origin gh-pages
	git worktree remove --force $(DEPLOY_DIR)

.PHONY: all _sites _sites_safe publish deploy

