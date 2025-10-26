.PHONY: help init add-subtrees pull-all pull-python pull-node pull-go push-python push-node push-go

# Repository URLs
PYTHON_REPO := https://github.com/rjpruitt16/ezthrottle-python.git
NODE_REPO := https://github.com/rjpruitt16/ezthrottle-node.git
GO_REPO := https://github.com/rjpruitt16/ezthrottle-go.git

help:
	@echo "EZThrottle SDK Monorepo - Git Subtree Management"
	@echo ""
	@echo "Setup:"
	@echo "  make init           Initialize the monorepo"
	@echo "  make add-subtrees   Add all SDK repos as subtrees"
	@echo ""
	@echo "Pull Updates:"
	@echo "  make pull-all       Pull updates from all SDK repos"
	@echo "  make pull-python    Pull updates from Python SDK"
	@echo "  make pull-node      Pull updates from Node.js SDK"
	@echo "  make pull-go        Pull updates from Go SDK"
	@echo ""
	@echo "Push Changes:"
	@echo "  make push-python    Push changes to Python SDK repo"
	@echo "  make push-node      Push changes to Node.js SDK repo"
	@echo "  make push-go        Push changes to Go SDK repo"

init:
	@echo "🚀 Initializing monorepo..."
	git init
	git branch -m master main
	@echo "# EZThrottle SDKs\n\nOfficial SDKs for EZThrottle.\n\n## Installation\n\n- **Python:** \`pip install ezthrottle\`\n- **Node.js:** \`npm install ezthrottle\`\n- **Go:** \`go get github.com/rjpruitt16/ezthrottle-sdk/go\`" > README.md
	git add README.md
	git commit -m "Initial commit"
	@echo "✅ Monorepo initialized!"

add-subtrees:
	@echo "📦 Adding SDK repos as subtrees..."
	git subtree add --prefix=python $(PYTHON_REPO) main --squash
	git subtree add --prefix=node $(NODE_REPO) main --squash
	git subtree add --prefix=go $(GO_REPO) main --squash
	@echo "✅ All subtrees added!"

pull-all: pull-python pull-node pull-go
	@echo "✅ All SDKs updated!"

pull-python:
	@echo "⬇️  Pulling Python SDK updates..."
	git subtree pull --prefix=python $(PYTHON_REPO) main --squash

pull-node:
	@echo "⬇️  Pulling Node.js SDK updates..."
	git subtree pull --prefix=node $(NODE_REPO) main --squash

pull-go:
	@echo "⬇️  Pulling Go SDK updates..."
	git subtree pull --prefix=go $(GO_REPO) main --squash

push-python:
	@echo "⬆️  Pushing Python SDK changes..."
	git subtree push --prefix=python $(PYTHON_REPO) main

push-node:
	@echo "⬆️  Pushing Node.js SDK changes..."
	git subtree push --prefix=node $(NODE_REPO) main

push-go:
	@echo "⬆️  Pushing Go SDK changes..."
	git subtree push --prefix=go $(GO_REPO) main
