# SPDX-License-Identifier: LGPL-3.0-only
# Copyright 2026 Canonical Ltd.

BEGIN {
    prefix = "## [" ver "] - "
}

found {
    if ($0 ~ /^## \[/)
        exit
    print
    emitted = 1
    next
}

index($0, prefix) == 1 && substr($0, length(prefix) + 1) ~ /^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]$/ {
    found = 1
}

END {
    if (!emitted)
        exit 1
}
