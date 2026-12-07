# MATH310 · Computer Book

[Read the Computer Book](MATH310-Computer-Book.pdf) · 38 pages

A growing practical companion to MATH310. This first instalment introduces Geomstats and supplies computational practice for Unit 1.

## Contents

1. Basic workflow, backends, point representations, batches, membership and projection.
2. Spherical coordinates, principal angles and explicit chart transitions.
3. Tangent vectors, chart metrics, numerical derivatives, path lengths and a geodesic API preview.
4. Matrix-valued spaces, projective/Grassmannian representations and a first Fréchet mean.
5. A Unit 1 project with checks and a worked script.

The 12 numbered computational exercises have hints and worked answers. Each notebook includes its corresponding solution cells after the exercise statement.

## Install from the repository root

The examples use **Geomstats 2.8.0** with the **NumPy backend**. They were checked with Python 3.12, NumPy 2.3.5 and SciPy 1.17.0. This is a course compatibility target. The live documentation may describe development APIs with different constructors and coordinate classes.

```sh
python -m venv .venv-math310
source .venv-math310/bin/activate
python -m pip install -r maths/300/math310/computer-book/requirements.txt
python -m ipykernel install --user --name academy-geometry \
  --display-name "Python (Academy Geometry)"
python -m jupyterlab
```

On Windows activate the environment through its platform-specific activation script. For Conda, create and activate a Python 3.12 environment before the same pip and kernel-registration commands.

Choose **Python (Academy Geometry)** when opening the notebooks.

## Labs

| Lab | Executed notebook | Paired script |
| --- | --- | --- |
| 1 · First steps | [Notebook](labs/01_first_steps.ipynb) | [Python](labs/01_first_steps.py) |
| 2 · Coordinates and charts | [Notebook](labs/02_coordinates.ipynb) | [Python](labs/02_coordinates.py) |
| 3 · Measurements and paths | [Notebook](labs/03_measurements.ipynb) | [Python](labs/03_measurements.py) |
| 4 · Other spaces and statistics | [Notebook](labs/04_spaces_and_statistics.ipynb) | [Python](labs/04_spaces_and_statistics.py) |
| Unit 1 project | | [Worked Python script](labs/project_unit01.py) |

Restart the kernel and run each notebook from the first cell. Use the notebook's `labs/` folder as its working directory. The paired scripts can also be run from the repository root:

```sh
python maths/300/math310/computer-book/labs/01_first_steps.py
python maths/300/math310/computer-book/labs/02_coordinates.py
python maths/300/math310/computer-book/labs/03_measurements.py
python maths/300/math310/computer-book/labs/04_spaces_and_statistics.py
python maths/300/math310/computer-book/labs/project_unit01.py
```

Select the NumPy backend before importing Geomstats in a fresh process. It is selected at the start of every lab.

## Rebuild notebooks, figures and PDF

The Python scripts are the source for both notebook cells and printed code excerpts. Their tagged cells let the Typst source include the actual executed code.

```sh
python maths/300/math310/computer-book/build_notebooks.py --kernel academy-geometry
typst compile --root . maths/300/math310/computer-book/main.typ MATH310-Computer-Book.pdf
```

The builder executes the notebooks and extracts their plot outputs as SVGs used in the book. It also supports `--in-process`, using actual IPython execution and rich-output capture when kernel startup is restricted. The supplied notebook outputs were produced through this mode. All scripts and the project were also executed directly.

## Coordinate conventions

- The default sphere stores ambient triples, so `Hypersphere(dim=2).shape` is `(3,)`.
- Geomstats 2.8.0 spherical coordinates are `[polar_angle, azimuth]`, with polar angle measured from the north pole.
- Unit 1 uses longitude and latitude. Convert using `polar_angle = pi/2 - latitude`, `azimuth = longitude`.
- Compare reconstructed ambient points in angle round trips. A principal angle can jump across a seam.
- `charts.py` contains Academy-written upper-hemisphere and stereographic formulas. These functions are used alongside Geomstats, and their mathematical domains are described in Unit 1.
- Sphere `metric_matrix` in the default extrinsic representation acts on three ambient tangent components. The two-dimensional coordinate metric is obtained with the chart Jacobian as `J.T @ G @ J`.

## Sources

- [Miolane et al. (2018), arXiv:1805.08308](https://arxiv.org/abs/1805.08308)
- [Geomstats First steps](https://geomstats.github.io/getting_started/first-steps.html)
- [Geomstats API reference](https://geomstats.github.io/api/index.html)
- [Hypersphere source documentation](https://geomstats.github.io/_modules/geomstats/geometry/hypersphere.html)
- [Learning API reference](https://geomstats.github.io/api/geomstats.learning.html)
- [Published Geomstats 2.8.0 package](https://pypi.org/project/geomstats/2.8.0/)

Documentation checked on 7 December 2026. Examples were verified against the installed 2.8.0 source as well as the live documentation. The paper's early class names and TensorFlow/Keras examples reflect the 2018 implementation.

Later course units can add new chapters, tagged Python labs and exercises to this book, then regenerate the corresponding outputs.
