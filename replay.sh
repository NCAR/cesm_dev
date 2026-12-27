#!/bin/bash

set -e

# Created 2026-12-16 13:58:39

CASEDIR="/glade/campaign/cesm/cesmdata/cseg/runs/cesm2_0/b.e30_alpha12a.B1850_LTso.ne30_t233_wgx3.445"

/glade/work/hannay/cesm_tags/cesm3_0_alpha12a/cime/scripts/create_newcase --compset 1850_CAM70%LT_CLM60%BGC-CROP_CICE_MOM6%MARBL-BIO_MOSART_DGLC%NOEVOLVE_WW3_SESP --res ne30pg3_t233_wg37 --case "${CASEDIR}" --run-unsupported --project 93300722

cd "${CASEDIR}"

./case.setup --reset

./case.build --clean

./case.setup

./case.setup --reset

./preview_namelists

./xmlchange CAM_CONFIG_OPTS=" -pcols 9" --append

./xmlchange CASE_GIT_REPOSITORY=git@github.com:NCAR/cesm_dev.git

./xmlchange RUN_REFCASE=b.e30_alpha08o.B1850C_MTso.ne30_t232_wgx3.334

./xmlchange RUN_REFDATE=0101-01-01

./xmlchange RUN_TYPE=hybrid

./xmlchange GET_REFCASE=true

./xmlchange RUN_REFDIR=cesm2_init

./xmlchange OCN_DIAG_MODE=production

./preview_namelists

./xmlchange ROF2OCN_ICE_RMAPNAME=/glade/work/gmarques/cesm/tx2_3/runoff_mapping/iceberg/map_r05_to_tx2_3v3_nnsm_e100r100sh_e250r250nh_merged_modified_icbant_deep1000ramp65to60r3250_261210.nc

./xmlchange JOB_PRIORITY=special --force

./xmlchange PROJECT=CESM0024,RESUBMIT=25,STOP_N=4,STOP_OPTION=nyears

./xmlchange PROJECT=CESM0024

./xmlchange JOB_WALLCLOCK_TIME=12:00:00 --subgroup case.run

./case.build

./case.build

./preview_namelists

./xmlchange ROF2OCN_ICE_RMAPNAME=/glade/work/gmarques/cesm/tx2_3/runoff_mapping/iceberg/map_r05_to_tx2_3v3_nnsm_e100r100sh_e250r250nh_merged_modified_icbant_deep1000ramp65to60r3250_261210.nc

./xmlchange JOB_PRIORITY=special --force

./xmlchange PROJECT=CESM0024,RESUBMIT=25,STOP_N=4,STOP_OPTION=nyears

./xmlchange PROJECT=CESM0024

./xmlchange JOB_WALLCLOCK_TIME=12:00:00 --subgroup case.run

./case.build

./preview_namelists

./xmlchange ROF2OCN_ICE_RMAPNAME=/glade/work/gmarques/cesm/tx2_3/runoff_mapping/iceberg/map_r05_to_tx2_3v3_nnsm_e100r100sh_e250r250nh_merged_modified_icbant_deep1000ramp65to60r3250_261210.nc

./xmlchange JOB_PRIORITY=special --force

./xmlchange PROJECT=CESM0024,RESUBMIT=25,STOP_N=4,STOP_OPTION=nyears

./xmlchange PROJECT=CESM0024

./xmlchange JOB_WALLCLOCK_TIME=12:00:00 --subgroup case.run

./case.build

./case.build

./xmlchange MARBL_DIAG_MODE=minimal

./case.submit

./xmlchange RESUBMIT=17

./case.submit

./case.submit

./xmlchange RESUBMIT=0

