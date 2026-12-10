# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := valkey/valkey
BASE_IMAGE_VERSION_SUFFIX := -alpine

BASE_IMAGE_DIGEST_7.2.16-alpine := sha256:d90ff9213eb31a08fc2de2dcb335def0655236e9ec4670460d1d695e2307ca15
BASE_IMAGE_DIGEST_8.0.13-alpine := sha256:b23de67413bb65ba0f5b8305b4da0826150c5812dfa37af293524396dfd6c8fa
BASE_IMAGE_DIGEST_8.1.12-alpine := sha256:c3b7a10e8080c9de0c61791a78c791b293fa440e791d7b67bcd2be968f3446a7
BASE_IMAGE_DIGEST_9.0.9-alpine := sha256:75c72b6efb7bce078ec1c79dd3b62c77ec0e31914db2ea44a87ea993967a3e88
BASE_IMAGE_DIGEST_9.1.5-alpine := sha256:032c1b5d24d87497ad29fb4aeaad05205cf04a3659fa2971fb7a0c33644e6fee
BASE_IMAGE_DIGEST_9.2.2-alpine := sha256:ae04a5023e8dcdcf6aee74542ca38e1e55769bad888e7b2fb99c232b6a63b21a

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
