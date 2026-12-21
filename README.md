# container-openlisem

## Description

This git repo contains the files necessary to create a singularity container for openlisem.

## Before container creation
To use the code, there are a couple of changes that need to be done:
 * In the openlisem installation section of `openlisem.def`:
   * Change the credentials used to pull the code
   * Change the branch used (if necessary)
   * Change the checkout (if necessary)
* Install apptainer, follow the instructions on: https://apptainer.org/docs/admin/1.3/installation.html

The rest should be self explanatory and not need changing

## Container creation
To create a new container, use the following command line

    sudo singularity build openlisem{/,.def}

## Container usage
To use the container to run openlisem, do this :

    SIF=openlisem.sif
    RUNFILE=./lisem_run_folder/runfile.run
    singularity exec $SIF /opt/openlisem/build/Lisem -ni -r ${RUNFILE}

## Previous GUI output solution
The older version of OpenLISEM < 7.4, could not run without a graphic environment. To solve this several alternative solutions were added to the container in previous version. The current container and OpenLISEM 7.4 are tested on a headless system and work well.