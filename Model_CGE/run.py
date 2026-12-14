# ======================================================================
# Setting up Python 
# ======================================================================
%load_ext autoreload
%autoreload 2

import os 
import sys
import subprocess
import dreamtools as dt
from dreamtools.gamY import run
import shutil 

## Set local paths
root = dt.find_root()
sys.path.insert(0, root)
import paths

## Set working directory
os.chdir(fr"{root}/Model")
os.makedirs("Output", exist_ok=True)

## Set root path
root_path = os.path.dirname(os.getcwd()).replace("\\", "/")


# %% Kør opgave 1 - Introduktion til GAMS
run("Opgave1/opgave_1.gms")

# %% Kør opgave 2 - Verdens simpleste ligevægtsmodel
run("Opgave2/opgave_2_1.gms")
run("Opgave2/opgave_2_2.gms")

# %% Kør opgave 3 - Verdens næst-simpleste ligevægtsmodel
run("Opgave3/opgave_3_1.gms")
run("Opgave3/opgave_3_2.gms")

# %% Kør opgave 4 - En lille åben økonomi
run("Opgave4/opgave_4_1.gms")
run("Opgave4/opgave_4_2.gms")




