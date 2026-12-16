# Everyday commands. Run `make help` for the list.
.DEFAULT_GOAL := project
.PHONY: help setup project open test new save-team

help:
	@echo "make setup        one-time Mac setup (Xcode check, XcodeGen, signing, open)"
	@echo "make              regenerate Lab.xcodeproj and open it (run after every git pull)"
	@echo "make test         build + run all tests on a simulator (what CI runs)"
	@echo "make new NAME=X   scaffold a prototype, e.g. make new NAME=Breath"
	@echo "make save-team    save the signing team you picked in Xcode"

setup:
	@./scripts/setup.sh

project:
	@xcodegen generate --quiet
	@open Lab.xcodeproj

open:
	@open Lab.xcodeproj

test:
	@./scripts/test.sh

new:
	@./scripts/new-prototype.sh "$(NAME)" "$(SUMMARY)"

save-team:
	@./scripts/save-team.sh
