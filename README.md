# Reinforcement learning for energy use in buildings

Bachelor's thesis in Bioinformatics, University of Verona, 2025. SAC, PPO and TD3 are compared on the control of batteries in simulated buildings, with [CityLearn](https://github.com/intelligent-environments-lab/CityLearn). Supervisors: Daniele Meli and Alessandro Farinelli.

This is a fork of [Isla-lab/CityLearnRL-Bioinformatica](https://github.com/Isla-lab/CityLearnRL-Bioinformatica).

## Experiment

- Two buildings (1 and 5) of the CityLearn Challenge 2022 dataset, seven days, one agent for both.
- The reward is the cost of the electricity, with a penalty that grows when energy is bought with a charged battery or sold with an empty one.
- 1,000 training episodes and 5 seeds for each algorithm, on the implementations of Stable-Baselines3.

## Results

Mean reward over the last 100 complete episodes, 5 seeds. Closer to zero is better.

| Algorithm | Reward | Standard deviation between seeds |
|---|---|---|
| SAC | −98.1 | 0.8 |
| TD3 | −101.8 | 2.9 |
| PPO | −143.0 | 12.2 |

SAC and TD3 are stable after about 100 episodes. PPO improves until the end and stays lower.

The numbers come from `notebooks/models/results/`, one file per algorithm and seed:

```python
import pandas as pd

for name in ["sac", "td3", "ppo"]:
    files = [f"notebooks/models/results/{name}_rewards_seed{s}.csv" for s in range(5)]
    seeds = [pd.read_csv(f)["0"] for f in files]
    last = [r[r != 0].tail(100).mean() for r in seeds]
    print(name, round(pd.Series(last).mean(), 1), round(pd.Series(last).std(), 1))
```

The SAC and TD3 files end with a row at 0, an episode that had not started yet when training stopped. If that row is counted, the means are −97.1 and −100.8.

### Files not to use

- `notebooks/results/td3_rewards_seed0.csv` to `seed4.csv` are five copies of the PPO file for seed 4. The TD3 rewards are the ones in `notebooks/models/results/`.
- `notebooks/results/log_*.csv`, and the plots in `notebooks/results/` and `notebooks/plots/`, belong to earlier and shorter runs.

## Second experiment

`AICrowdTesting/` trains PPO on a small environment written for this project. It follows the measures of the CityLearn Challenge 2023 (comfort, emissions, grid, resilience) on generated data, not on the data of the challenge. It has no part in the table above.

## Run

Python 3.8.

```bash
pip install setuptools==65.5.0 "wheel<0.40.0"
pip install -r requirements.txt
jupyter lab notebooks/models/PPO_TD3_tutorial.ipynb
```

The first cells of the notebook install the other packages it needs. `docs/COMPATIBILITY_GUIDE.md` explains why the versions of Gym and Stable-Baselines3 are pinned.

## Structure

| Path | Content |
|---|---|
| `notebooks/models/PPO_TD3_tutorial.ipynb` | Training and comparison of the three algorithms |
| `notebooks/models/tutorial.ipynb` | Tutorial of the CityLearn authors, the starting point |
| `notebooks/models/results/` | Rewards of the 15 runs |
| `AICrowdTesting/` | Second experiment |
| `ssh_cluster/` | TD3 training on a remote machine |
| `thesis_files/` | Slides and speech of the thesis defence, in Italian |

The trained models are no longer in the tree. They are in the history, at commit `b15f462`.

## Licence

MIT, see [LICENSE](LICENSE). The tutorial notebook and the building data belong to the CityLearn project.

## Author

Jacopo Parretti
