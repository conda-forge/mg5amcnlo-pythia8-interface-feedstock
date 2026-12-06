#!/bin/sh
# Installed as $PREFIX/MG5_aMC/HEPTools/MG5aMC_PY8_interface/MG5aMC_PY8_interface
# in place of the real binary, which is in $PREFIX/bin.
#
# For the Pythia8 shower, mg5amcnlo copies this file into the run directory
# (Events/<run>/PY8_parallelization/) and executes the copy. The real binary
# finds libpythia8 and libHepMC through a relative rpath (@loader_path/../lib
# on macOS, $ORIGIN/../lib on Linux), which does not resolve from a copy, and
# on macOS SIP strips the DYLD_LIBRARY_PATH that mg5amcnlo sets as a fallback.
# A copy of this script still runs the installed binary, as the build script
# writes the absolute prefix below, which conda relocates at install time.
# c.f. https://github.com/conda-forge/mg5amcnlo-pythia8-interface-feedstock/issues/2
exec "@PREFIX@/bin/MG5aMC_PY8_interface" "$@"
