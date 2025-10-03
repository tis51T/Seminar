@echo off
REM You can change the sl to find the best hyperparameter.
for %%s in (7e-5) do (
    echo %%s
    python MAESC_training.py ^
        --dataset twitter15 ./src/data/jsons/twitter15_info.json ^
        --checkpoint_dir ./ ^
        --model_config config/pretrain_base.json ^
        --log_dir 15_aesc ^
        --num_beams 4 ^
        --eval_every 1 ^
        --lr %%s ^
        --batch_size 16 ^
        --epochs 35 ^
        --grad_clip 5 ^
        --warmup 0.1 ^
        --seed 66 ^
        --checkpoint ./checkpoint/pytorch_model.bin
)