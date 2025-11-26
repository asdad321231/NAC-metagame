from auto_psro_trainer import run
import torch
import wandb
import argparse

torch.set_printoptions(sci_mode=False)

def run_exp(params_def,args):
    # seed_list = [36,37,38,39,40,41,42]
    for seed in range(1,21):
        best_model = run(params_def,args,seed)

if __name__ == "__main__":

    params_def = dict(
        dim = 10,
        inner_lr = 25,
        outer_lr = 0.01,
        test_lr = 10,
        total_iters = 100,
        inner_train_iters = 5,
        exploit_iters = 20,
        psro_iters = 15,
        batch_size = 5,
        model_size = 'gru',
        grad_clip_val = 10,
        seed=53,
        dir = 'model_saved'
    )

    args = argparse.Namespace(**params_def)
    run_exp(params_def,args)

    # new_config = params_def
    # wandb_run = wandb.init(config=new_config, project='nac-gos')
    #
    # run_exp(wandb_run)