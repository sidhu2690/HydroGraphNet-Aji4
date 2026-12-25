#!/bin/bash
cd /media/storage/sidhu/hydrographnet_final
export OMP_NUM_THREADS=4
../HydroGraphNet/hydro/bin/python -m torch.distributed.run --standalone --nproc_per_node=2 train.py --config configs/aji4_14.yaml --resume 2>&1 | tee -a train.log
