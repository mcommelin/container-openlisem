#!/bin/bash
#SBATCH --job-name=singularity
#SBATCH --time=1:00:00
#SBATCH --ntasks=1
#SBATCH --nodes=1
#SBATCH --mail-type=START,FAIL,TIME_LIMIT_80
#SBATCH --mail-user="fill user email"
#SBATCH --cpus-per-task=32
#SBATCH --mem-per-cpu=4G
#SBATCH --output=%A_%a_%N_%J.out
#SBATCH --error=%A_%a_%N_%J.error
#SBATCH --partition=ubuntu


set -o nounset
set -o errexit


#set -o xtrace
#set -o verbose

hostname -f

module load slurm
module load singularity
SIF=/path/to/openlisem.sif
#export SINGULARITY_BIND="/path/to/shared/storage"
#export RUNFILE=${SINGULARITY_BIND}/test_run_lisem/pesticide.run
RUNFILE=/path/to/runfile.run
singularity exec $SIF xvfb-run /opt/openlisem/build/Lisem -r ${RUNFILE}
