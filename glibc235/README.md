# uWebSockets.js v20.72.0 — Linux x64 binaries for glibc 2.35 (Ubuntu 22.04)

Upstream `v20.72.0` (commit `c452ac24524c`) ke Linux x64 binaries `GLIBC_2.38` maangte hain
(`__isoc23_strtol` waghera), isliye Ubuntu 22.04 (glibc 2.35) pe load nahi hote.
Is tag me sirf `uws_linux_x64_{127,137,147}.node` badle hain. Baaki files upstream jaisi hain.

## Build
- Source: `uNetworking/uWebSockets.js` @ `42aee84b3677747ec7417c406c593898e81f2100` (`source_commit`), submodules ke saath.
- `ubuntu:22.04` container me `glibc235/build-in-jammy.sh`: upstream `build.c`, sirf compiler `clang-18` → `clang-15` badla (jammy me clang-18 nahi hai).

```bash
git clone https://github.com/uNetworking/uWebSockets.js src && cd src
git checkout 42aee84b3677747ec7417c406c593898e81f2100 && git submodule update --init --recursive --depth 1
cd .. && docker run --rm -v $PWD/src:/src -v $PWD/glibc235/build-in-jammy.sh:/build.sh:ro ubuntu:22.04 sh /build.sh
```

Nateeja `src/dist/uws_linux_x64_*.node`: sabse uncha `GLIBC_2.35`, koi `__isoc23_*` symbol nahi.

## Checksums (sha256)
```
a890173184c39c84e38014a81436e45d82793309df468a2fde530c135cc64da4  uws_linux_x64_127.node
0ba6590f72f4441cbd14a21fd3bd65ef2078f0a75f003ec41e333f5a3907de4e  uws_linux_x64_137.node
62a99c79a24f0dce38aeecf05e518e16be8b19f59bf18fcefd9363f498d1020d  uws_linux_x64_147.node
```

## Dhyan
- Linux arm64, macOS aur Windows binaries upstream wali hi hain (arm64 Linux abhi bhi glibc 2.38 maangta hai).
- uWS upgrade karte waqt naye tag ke `source_commit` se dobara build karo aur naya tag banao (`v<version>-glibc235`).
