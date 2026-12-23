# Vivado Revision Control Export

This directory is organized for git check-in.

## Check In
- Sources/
- Scripts/
- .gitignore
- README.md
- Sources/Constraints/ (includes DFX pblock constraints if present)
- Sources/Checkpoints/ if present and intentionally versioned
- Sources/NoC/ if present

Sources/ReferencedData/ contains files required by exported IP/BD Tcl properties.
Keep these files even if copies also appear in Sources/Data/.

Note: <proj_name>.xpr is intentionally NOT part of this export or check-in --
this skill recreates the project deterministically via Scripts/build.tcl
instead of revision-controlling the XPR itself.

## Do Not Check In
- .Xil/
- *.jou, *.log, vivado*.backup.*
- basys3_audio.cache/
- basys3_audio.gen/
- basys3_audio.hw/
- basys3_audio.ip_user_files/
- basys3_audio.runs/
- basys3_audio.sim/
- basys3_audio.srcs/

## Recreate
Run Vivado in batch mode with Scripts/build.tcl to recreate the project from the checked-in sources.
