jupyter-pytorch.sif: makefile image.def
	singularity build --fakeroot jupyter-pytorch.sif image.def
build: jupyter-pytorch.sif

run: build
	singularity exec --bind ./notebooks:/apps/notebooks --bind ./container_bashrc:/apps/container_bashrc jupyter-pytorch.sif /bin/bash --rcfile /apps/container_bashrc

