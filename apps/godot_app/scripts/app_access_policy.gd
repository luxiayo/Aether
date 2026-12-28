extends RefCounted

# Paid restrictions are removed in this build: StoreKit products are not
# loaded and neither the catalog limit nor the Minori coffee entitlement is
# enforced on any platform.

static func purchases_supported(platform_name: String) -> bool:
    return false

static func catalog_limit_enabled(platform_name: String, debug_build: bool, secret_unlocked: bool) -> bool:
    return false

static func beta_access_enforced(platform_name: String, debug_build: bool) -> bool:
    return false

static func coffee_sponsorship_available(platform_name: String) -> bool:
    return platform_name in ["Android", "Linux"]
