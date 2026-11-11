# Digits

Your task is to get a small handwritten digit recognition project working again.
The pipeline uses a C++ preprocessing library and a PyTorch model to classify
8×8 images. The dataset and model are already supplied. You’ll repair the
baseline, integrate changes from other development lines, and recover from a
training regression. The final submission includes both the working code and
the Git history that shows how you got there.

## 1. Fork, clone, and set up

Use Linux x86-64 or Ubuntu under WSL2. Install Git and
[Miniforge](https://github.com/conda-forge/miniforge#install). No GPU is needed.

Fork this repository on GitHub. Clone **your fork** and run the setup script:

```bash
git clone https://github.com/YOUR-USERNAME/ToNG-workshop.git
cd ToNG-workshop
bash bootstrap.sh
conda create -n hybridml-rescue --file conda-linux-64.lock
conda activate hybridml-rescue
```

Replace `YOUR-USERNAME` with your GitHub username. If you renamed your fork,
use its actual URL and directory name. Bootstrap puts you on `submission`
at the baseline and sets up local `upstream/*` references to the available
changes. Do all your work on `submission`. Run `git branch --show-current`
to confirm your branch and `git log --all --graph --oneline --decorate` to
inspect the history.

## 2. Get the baseline building

Start with `bash scripts/build.sh`. The baseline has defects, so expect the
first build or subsequent tests to fail. Read the output, make a targeted
change, and rerun the relevant check. Use `bash scripts/check.sh project` to
check the environment, build the native library, and run the public tests.
Commit your baseline repairs before integrating the upstream changes.

## 3. Integrate the development changes

1. Merge the **native-validation** development line. Resolve the conflicts so
   the integration keeps both your repairs and the incoming behavior. Run the
   public checks again.
2. Cherry-pick the **data-loader** fix onto `submission`. Bring over the
   individual commit, leaving the other development line out of the merge history.
3. Merge the **training-logging** development line. Run the full check below,
   inspect the incoming history for the CPU execution regression, and use
   `git revert` on the responsible commit. Keep the useful training changes.

Use merge commits for both integrations. Keep your intermediate commits and
the revert on `submission` so the grader can verify the workflow. Commit
messages and the number of repair commits are up to you.

## 4. Validate and submit

```bash
bash scripts/check.sh final
```

The final check builds the project, runs the public tests, trains the model on
CPU, and evaluates its predictions. Aim for at least **85% holdout accuracy**.
The grader also verifies your Git operations and checks a fresh training run.
Keep the supplied dataset, model, environment, tests, and check scripts unchanged.

Commit your code changes and push:

```bash
git status
git push -u origin submission
```

Paste your **public fork URL** into the final project page at
[quiz.tongclass.ac.cn](https://quiz.tongclass.ac.cn) when submissions open.
Submit source code only. Build products, environments, and trained weights
should stay on your machine.
