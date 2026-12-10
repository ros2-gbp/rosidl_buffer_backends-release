Source: @(Package)
Section: misc
Priority: optional
Maintainer: @(Maintainer)
Build-Depends: debhelper (>= @(debhelper_version).0.0), @(', '.join(BuildDepends))
Homepage: @(Homepage)
Standards-Version: 3.9.2

Package: @(Package)
Architecture: any
Depends: ${shlibs:Depends}, ${misc:Depends}, @(', '.join(Depends))
# The minimum driver version comes from the CUDA toolkit the buildfarm
# builds the package with: that is CUDA 13, and 580.65.06 is the first
# driver that runs CUDA 13 applications.
# Where the driver is not installed through apt, such as in a GPU
# container, apt-get install --no-install-recommends skips the driver.
Recommends: libcuda.so.1 (>= 580.65.06)
@[if Conflicts]Conflicts: @(', '.join(Conflicts))@\n@[end if]@
@[if Replaces]Replaces: @(', '.join(Replaces))@\n@[end if]@
Description: @(Description)
