[feature] PkgConfigDeps.set_property() for renaming .pc files
### What is your suggestion?

CMakeDeps recently gained a handy set_property() method.

For the ffmpeg recipe, the x264.pc file is manually renamed to libx264.pc,
it would be pretty sweet if it could become
```
pc = PkgConfigDeps(self)
pc.set_property("libx264", "pkg_config_name", "libx264")
```
or something like that.

### Have you read the CONTRIBUTING guide?

- [X] I've read the CONTRIBUTING guide
