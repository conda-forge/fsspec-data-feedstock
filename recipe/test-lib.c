#include <fsspec_data.h>

int main(void) {
    const struct fsspec_data_handle *registry = fsspec_data_registry_v1();
    return fsspec_data_abi_version() == FSSPEC_DATA_ABI_VERSION &&
           registry && registry->abi_version == FSSPEC_DATA_ABI_VERSION ? 0 : 1;
}
