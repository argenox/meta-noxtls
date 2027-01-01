#!/usr/bin/env bash
set -euo pipefail

layer_root=$(cd "$(dirname "$0")/.." && pwd)

for path in README.md LICENSE conf/layer.conf \
  recipes-crypto/noxtls/noxtls_0.5.50.bb \
  recipes-core/packagegroups/packagegroup-noxtls.bb \
  scripts/validate-yocto.sh; do
  test -f "${layer_root}/${path}"
done

grep -Fq 'BBFILE_COLLECTIONS += "noxtls"' "${layer_root}/conf/layer.conf"
grep -Fq 'LAYERDEPENDS_noxtls = "core"' "${layer_root}/conf/layer.conf"
grep -Fq 'SRCREV = "131b18e47eada236d041408a7e3ab4c4b1e7d3ba"' \
  "${layer_root}/recipes-crypto/noxtls/noxtls_0.5.50.bb"
grep -Fq 'RDEPENDS:${PN} = "noxtls"' \
  "${layer_root}/recipes-core/packagegroups/packagegroup-noxtls.bb"

echo "meta-noxtls layer structure: PASS"
