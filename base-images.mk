# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := valkey/valkey
BASE_IMAGE_VERSION_SUFFIX := -alpine

BASE_IMAGE_DIGEST_7.2.17-alpine := sha256:0fb712c464b1bc0182228ea27a0b17e72c6ee858ddf2bdfbc198a603f4782698
BASE_IMAGE_DIGEST_8.0.14-alpine := sha256:2709923c2c861ce9a19198b55af0c702b57652484d33ffd3e51769d12b7090ef
BASE_IMAGE_DIGEST_8.1.13-alpine := sha256:bed06242130285d540e3ab29a3a4128b72a05aeef0753d89320d5c1bd9a3998f
BASE_IMAGE_DIGEST_9.0.9-alpine := sha256:75c72b6efb7bce078ec1c79dd3b62c77ec0e31914db2ea44a87ea993967a3e88
BASE_IMAGE_DIGEST_9.1.5-alpine := sha256:032c1b5d24d87497ad29fb4aeaad05205cf04a3659fa2971fb7a0c33644e6fee
BASE_IMAGE_DIGEST_9.2.2-alpine := sha256:ae04a5023e8dcdcf6aee74542ca38e1e55769bad888e7b2fb99c232b6a63b21a

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
