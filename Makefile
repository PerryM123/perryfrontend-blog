.PHONY: serve build new draft

slug = $(shell echo "$(title)" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-+|-+$$//g')

up:
	docker compose up -d

down:
	docker compose down

up-with-build:
	docker compose up --build

build:
	docker compose run --rm jekyll bundle exec jekyll build

new:
	@test -n "$(title)" || (echo 'Usage: make new title="My Post"'; exit 1)
	@f="_posts/$$(date +%F)-$(slug).md"; \
	test ! -e "$$f" || (echo "$$f already exists"; exit 1); \
	printf -- '---\nlayout: post\ntitle: "%s"\ndate: %s\ndescription: ""\n---\n\n' "$(title)" "$$(date '+%F %T %z')" > "$$f"; \
	echo "Created $$f"

draft:
	@test -n "$(title)" || (echo 'Usage: make draft title="My Draft"'; exit 1)
	@f="_drafts/$(slug).md"; \
	test ! -e "$$f" || (echo "$$f already exists"; exit 1); \
	printf -- '---\nlayout: post\ntitle: "%s"\ndescription: ""\n---\n\n' "$(title)" > "$$f"; \
	echo "Created $$f"
