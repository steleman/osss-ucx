#!/bin/bash
# For license: see LICENSE file at top-level

set -e

mkdir -p m4
autoreconf -vif .
rm -rf autom4te.cache
