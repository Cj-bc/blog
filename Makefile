BRANCH_DEST := publish
SHELL := /usr/bin/bash
NPX := $(shell which npx)

# ---------- File dependencies ----------

site/node_modules: site/package-lock.json
	cd site && npm ci
	touch site/node_modules

# ---------- Commands ----------
test: blog-build

check: site/node_modules
	cd site && npx astro --version
	cd site && npm run check

blog-build: site/node_modules
	shopt -s nullglob; cp posts/*.{org,md} site/src/content/blog/
	cd site && npm run build
	cp -r site/dist ./_site

blog-publish: blog-build
	git switch $(BRANCH_DEST)
	cp -a _site/. .
	git add -A
	git commit -m "auto commit: new build" || echo "Notice: no change has been occured. Nothing was committed"
	git switch -

pushExperiment:
	git branch experiment
	git push --force origin experiment
	git branch -d experiment
