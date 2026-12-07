# %% [markdown]
# # Lab 4 · Other spaces and a first statistical calculation
#
# This lab opens routes for later units. The sphere examples remain the
# reference model. Matrix-valued points have a point shape of their own.
# The statistical example is an exploration of the package, with the
# full theory of Fréchet means reserved for later study.

# %% [setup]
import os
os.environ["GEOMSTATS_BACKEND"] = "numpy"
import geomstats.backend as gs
from geomstats.geometry.hypersphere import Hypersphere
from geomstats.geometry.spd_matrices import SPDMatrices
from geomstats.geometry.special_orthogonal import SpecialOrthogonal
from geomstats.geometry.grassmannian import Grassmannian
from geomstats.learning.frechet_mean import FrechetMean

# %% [families]
spd = SPDMatrices(n=2)
rotations = SpecialOrthogonal(n=3)
positive_matrix = gs.array([[2., 0.5], [0.5, 1.]])
rotation = gs.array([[0., -1., 0.], [1., 0., 0.], [0., 0., 1.]])
print("SPD:", spd.dim, spd.shape, spd.belongs(positive_matrix))
print("SO(3):", rotations.dim, rotations.shape, rotations.belongs(rotation))
assert bool(spd.belongs(positive_matrix))
assert bool(rotations.belongs(rotation))

# %% [projective]
lines = Grassmannian(n=2, p=1)
spanning_vector = gs.array([1., 2.])
unit_vector = spanning_vector / gs.linalg.norm(spanning_vector)
line_projector = gs.outer(unit_vector, unit_vector)
opposite_projector = gs.outer(-unit_vector, -unit_vector)
print("Projective line dimension and storage:", lines.dim, lines.shape)
print("Projector:", line_projector)
assert bool(lines.belongs(line_projector))
assert gs.allclose(line_projector, opposite_projector)
assert gs.allclose(line_projector @ line_projector, line_projector)

# %% [plane_graph]
planes = Grassmannian(n=3, p=2)
a, b = 2.0, -1.0
basis = gs.array([[1., 0.], [0., 1.], [a, b]])
plane_projector = basis @ gs.linalg.inv(basis.T @ basis) @ basis.T
print("Plane projector:", plane_projector)
assert bool(planes.belongs(plane_projector))
assert gs.allclose(plane_projector @ basis, basis)

# %% [mean]
sphere = Hypersphere(dim=2)
data = gs.array([[1., 0., 0.], [0., 1., 0.]])
ambient_average = gs.mean(data, axis=0)
estimator = FrechetMean(space=sphere)
estimator.fit(data)
mean = estimator.estimate_
expected = gs.array([1., 1., 0.]) / gs.sqrt(2.)
print("Ambient average:", ambient_average)
print("Riemannian mean:", mean)
assert not bool(sphere.belongs(ambient_average))
assert bool(sphere.belongs(mean))
assert gs.allclose(mean, expected, atol=1e-5)
print("Distances from mean:", sphere.metric.dist(mean, data))

# %% [objectives]
def objective(candidate):
    return gs.mean(sphere.metric.squared_dist(candidate, data))

print("Objective at endpoint:", objective(data[0]))
print("Objective at mean:", objective(mean))
assert objective(mean) < objective(data[0])
# Normalising the ambient average agrees here by two-point symmetry.
normalised_average = sphere.projection(ambient_average)
assert gs.allclose(mean, normalised_average, atol=1e-5)

# %% [markdown]
# ## Try before reading the solutions
#
# **CB4.1** Test whether diag(1, -1) belongs to SPDMatrices(2). Explain why.
#
# **CB4.2** Make the projective-line projector from [2, 4], then from
# [-3, -6]. Compare both with line_projector.
#
# **CB4.3** Find the sphere mean of points on the equator at angles 0,
# pi/6 and pi/2. Compare its angle with that of the normalised ambient
# average. For this short arc, derive the intrinsic mean by averaging
# the unwrapped angles. Use that to check the estimator.

# %% [solutions]
print("CB4.1:", spd.belongs(gs.array([[1., 0.], [0., -1.]])))
for vector in [gs.array([2., 4.]), gs.array([-3., -6.])]:
    z = vector / gs.linalg.norm(vector)
    assert gs.allclose(gs.outer(z, z), line_projector)
print("CB4.2: identical projectors")
angles = gs.array([0., gs.pi / 6., gs.pi / 2.])
arc_data = gs.stack([
    gs.cos(angles), gs.sin(angles), gs.zeros_like(angles)
], axis=-1)
arc_mean = FrechetMean(space=sphere).fit(arc_data).estimate_
mean_angle = gs.arctan2(arc_mean[1], arc_mean[0])
normalised = sphere.projection(gs.mean(arc_data, axis=0))
ambient_angle = gs.arctan2(normalised[1], normalised[0])
print("CB4.3 intrinsic angle:", mean_angle)
print("CB4.3 normalised ambient angle:", ambient_angle)
print("CB4.3 exact short-arc angle:", 2. * gs.pi / 9.)
assert gs.allclose(mean_angle, 2. * gs.pi / 9., atol=1e-5)
assert not gs.allclose(mean_angle, ambient_angle, atol=1e-3)
