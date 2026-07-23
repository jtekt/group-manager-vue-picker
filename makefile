.PHONY: install dev build test publish patch minor major

PACKAGE_MANAGER := npm
PACKAGE_NAME := $(shell grep '"name"' package.json | head -1 | sed 's/.*"name": "\(.*\)".*/\1/')

install:
	$(PACKAGE_MANAGER) install

dev:
	$(PACKAGE_MANAGER) run dev

build:
	$(PACKAGE_MANAGER) run build
	@echo ""
	@echo "=========================================="
	@echo "✓ Package build successfully!"
	@echo "=========================================="
	@echo ""
	@echo "To test build locally, link this package:"
	@echo ""
	@echo "     make link"
	@echo ""
	@echo "Then in your test project run:"
	@echo "    npm link $(PACKAGE_NAME)"
	@echo ""

test:
	$(PACKAGE_MANAGER) test

publish: build
	$(PACKAGE_MANAGER) publish

link: build
	$(PACKAGE_MANAGER) link
	@echo ""
	@echo "=========================================="
	@echo "✓ Package linked successfully!"
	@echo "=========================================="
	@echo ""
	@echo "To use in your test project, run:"
	@echo ""
	@echo "    cd /path/to/your/test-project"
	@echo "    npm link $(PACKAGE_NAME)"
	@echo ""
	@echo "To unlink later, run: make unlink"
	@echo ""

unlink:
	$(PACKAGE_MANAGER) unlink
	@echo "✓ Package '$(PACKAGE_NAME)' unlinked"

patch:
	$(PACKAGE_MANAGER) version patch
	git push
	git push --tags

minor:
	$(PACKAGE_MANAGER) version minor
	git push
	git push --tags

major:
	$(PACKAGE_MANAGER) version major
	git push
	git push --tags