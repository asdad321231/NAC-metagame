import matplotlib.pyplot as plt
import numpy as np
import csv

def post_process(array):
    smoth_para  = 1
    new_array = []
    for i in range(len(array)):
        if i < len(array) - smoth_para:
            new_array.append(np.mean(array[i:i+smoth_para]))
        else:
            new_array.append(np.mean(array[i:None]))
    return new_array

performance_maddpg_seed = []
maddpg_results_path = 'psro training loss.csv'
with open(maddpg_results_path, 'r') as f:
    csv_reader = csv.reader(f)
    for idx in csv_reader:
        performance_maddpg_seed.append(float(idx[0]))

new_performance = post_process(performance_maddpg_seed)
fig = plt.figure(figsize=(8, 8))
ax1 = fig.add_subplot(111)
ax1.plot(new_performance)
plt.show()
