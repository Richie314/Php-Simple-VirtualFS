#!/bin/sh
set -eu

cd "$(dirname "$0")/.."
php_version=${PHP_VERSION:-8.3}
image="simple-virtualfs-tests:$php_version"

docker build --build-arg "PHP_VERSION=$php_version" --file demo/Dockerfile --tag "$image" .
docker run --rm --env COMPOSER_ALLOW_SUPERUSER=1 "$image" sh -euc '
    composer validate --no-check-publish
    find src tests demo -name "*.php" -exec php -l {} +
    composer test
'
