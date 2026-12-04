#!/bin/sh
# Detect JVM stack markers from file names only and print a routing plan.
# Usage: sh detect.sh <project-dir>
# Exit codes: 0 ok, 2 usage or input error.
set -eu
if [ "$#" -ne 1 ] || [ ! -d "$1" ]; then
  echo "usage: detect.sh <project-dir>" >&2
  exit 2
fi
dir=$1
list=$(cd "$dir" && find . -type f 2>/dev/null | LC_ALL=C sort)
has() {
  printf '%s\n' "$list" | grep -iE "$1" >/dev/null 2>&1 && echo yes || echo no
}
maven=$(has '/pom\.xml$')
gradle=$(has '/(build|settings)\.gradle(\.kts)?$')
kotlin=$(has '\.kts?$')
java=$(has '\.java$')
db=$(has '\.sql$|/db/migration/|/changelog|flyway|liquibase|Repository\.(java|kt)$')
queue=$(has 'kafka|rabbit|/sqs|queue|jms')
payment=$(has 'stripe|paypal|adyen|payment|billing|webhook')
tenant=$(has 'tenant')
contract=$(has 'openapi|swagger|pact|client\.(java|kt)$|controller\.(java|kt)$|feign|kafka|rabbit|queue')
build=none
[ "$maven" = yes ] && build=maven
[ "$gradle" = yes ] && build=gradle
[ "$maven" = yes ] && [ "$gradle" = yes ] && build=maven+gradle
lang=none
[ "$java" = yes ] && lang=java
[ "$kotlin" = yes ] && lang=kotlin
[ "$java" = yes ] && [ "$kotlin" = yes ] && lang=java+kotlin
jvm=no
if [ "$build" != none ] || [ "$lang" != none ]; then jvm=yes; fi
route=""
skipped=""
add() { if [ -z "$route" ]; then route=$1; else route="$route,$1"; fi; }
skip() { if [ -z "$skipped" ]; then skipped=$1; else skipped="$skipped,$1"; fi; }
if [ "$jvm" = yes ]; then
  if [ "$db" = yes ]; then add sk073; else skip sk073:no-db-markers; fi
  if [ "$db" = yes ] || [ "$tenant" = yes ] || [ "$queue" = yes ]; then add sk087; else skip sk087:no-tenant-data-markers; fi
  if [ "$payment" = yes ]; then add sk088; else skip sk088:no-payment-markers; fi
  if [ "$contract" = yes ]; then add sk092; else skip sk092:no-integration-markers; fi
  add sk089
else
  route=none
fi
[ -n "$skipped" ] || skipped=none
echo "jvm=$jvm"
echo "build=$build"
echo "language=$lang"
echo "db=$db"
echo "queue=$queue"
echo "payment=$payment"
echo "tenant=$tenant"
echo "route=$route"
echo "skipped=$skipped"
