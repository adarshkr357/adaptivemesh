if(NOT TARGET hermes-engine::libhermes)
add_library(hermes-engine::libhermes SHARED IMPORTED)
set_target_properties(hermes-engine::libhermes PROPERTIES
    IMPORTED_LOCATION "C:/Users/Zeltrax/.gradle/caches/8.13/transforms/bcfcfb8cc0c76cac64781485113f0789/transformed/hermes-android-0.81.0-release/prefab/modules/libhermes/libs/android.arm64-v8a/libhermes.so"
    INTERFACE_INCLUDE_DIRECTORIES "C:/Users/Zeltrax/.gradle/caches/8.13/transforms/bcfcfb8cc0c76cac64781485113f0789/transformed/hermes-android-0.81.0-release/prefab/modules/libhermes/include"
    INTERFACE_LINK_LIBRARIES ""
)
endif()

