# Fabric Loom compile setup and attempt

- Added Gradle settings/build/gradle properties for MC 1.21.1, Yarn build.3, Fabric Loader 0.16.10, Fabric API 0.110.0+1.21.1 and Java 21.
- Narrowed reconstruction mixin config to the only implemented Mixin source (`audio.SoundManagerResourceReloadMixin`) so it does not reference the 108 missing reconstruction classes.
- Compile could not be executed: no Gradle installed in environment; attempted Gradle 8.12 distribution download but DNS/network unavailable (`Could not resolve host: services.gradle.org`).
- Thus no claim of compile success or binary artifact. Compile verification remains blocked until Gradle and dependencies can be fetched.
