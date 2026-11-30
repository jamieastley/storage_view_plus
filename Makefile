tag_storage_view_plus_release:
	@read -p "Enter the version for this release:" version; \
	TAG=storage_view_plus-v$$version; \
	git tag -a $$TAG -m "$$TAG"; \
	echo "Tagged as: $$TAG"

tag_secure_storage_driver_plus_release:
	@read -p "Enter the version for this release:" version; \
	TAG=secure_storage_driver-v$$version; \
	git tag -a $$TAG -m "$$TAG"; \
	echo "Tagged as: $$TAG"