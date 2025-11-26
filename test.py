import numpy as np


dim = 10
payoffs_ = np.load('payoff.npy')
payoffs = payoffs_[:dim,:dim]
a = 0.1 * np.ones((1,10))
b = 0.1 * np.ones((10,1))
c = a @ payoffs @ b
print(c)