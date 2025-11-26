from psro import run_psro
from environment.gos import torchPop
import numpy as np


def gen_payoffs(dim, seed=0, test=False):
    num = np.random.uniform(0,0.1)
    payoffs_ = np.load('payoff.npy')
    payoffs = num * payoffs_[:dim,:dim]
    return payoffs

def sample_game(num=8, dim=100):
    game_list = [torchPop(2, dim) for _ in range(num)]
    nf_payoffs = [gen_payoffs(dim) for _ in range(num)]
    return game_list, nf_payoffs

dim = 10
inner_lr = 25
outer_lr = 0.01
test_lr = 10
total_iters = 100
inner_train_iters = 5
exploit_iters = 20
psro_iters = 20
batch_size = 5
model_size = 'gru'
grad_clip_val = 10
seed = 42
dir = 'model_saved'

model_list = []
# For testing NAC, load the model here

# m = meta_solver_small().to(device)
# m.load_state_dict(torch.load('./pretrain_model/step5/model.pt')) or /step9/model.pt
# model_list = [m]
# method_list = ['auto']

# For testing Nash-PSRO/Uniform/Self-play/PSRO-RN,
method_list = 'self-play'
# method_list = 'psro'

for overall_iter in range(total_iters):
    print(f'The overall iteration is {overall_iter}')
    game, nf_payoffs = sample_game(num=batch_size, dim=dim)
    batch_losses = []
    for ng, g in enumerate(game):
        print(f'Training on game {ng}')
        payoffs = nf_payoffs[ng]
        torch_pop = g
        num_stop = 2

        exp = run_psro(torch_pop, payoffs, model=None, algo=method_list, iters=5, lr=.2, train_iters=10, seed=0)
        batch_losses.append(exp)
    print(f'Final evaluation exploitability: {np.mean(batch_losses)}')

    f = open('./pictures/10sp/1.1training loss.csv', 'a')
    f.write(str(np.mean(batch_losses)) + '\n')