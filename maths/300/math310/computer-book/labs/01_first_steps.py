# %% [markdown]
# # Lab 1 · First steps with Geomstats
#
# Predict each result, run the cell, then explain its shape and geometric
# meaning. This lab uses Geomstats 2.8.0 with its NumPy backend.
# Choose the kernel installed by the Computer Book setup instructions.

# %% [setup]
import os
os.environ["GEOMSTATS_BACKEND"] = "numpy"

from importlib.metadata import version
import geomstats.backend as gs
from geomstats.geometry.euclidean import Euclidean
from geomstats.geometry.hypersphere import Hypersphere

print("Geomstats:", version("geomstats"))
print("NumPy:", version("numpy"))

# %% [space]
sphere = Hypersphere(dim=2)
plane = Euclidean(dim=2)
print("Sphere dimension and stored shape:", sphere.dim, sphere.shape)
print("Plane dimension and stored shape:", plane.dim, plane.shape)
assert sphere.dim == 2 and sphere.shape == (3,)

# %% [markdown]
# The sphere has two local degrees of freedom, but a point is stored as
# three ambient coordinates. A batch of N sphere points has shape (N, 3).

# %% [membership]
p = gs.array([1.0, 0.0, 0.0])
off_sphere = gs.array([2.0, 0.0, 0.0])
points = gs.stack([p, off_sphere])
print("Point:", sphere.belongs(p))
print("Batch:", sphere.belongs(points))
assert gs.all(sphere.belongs(points) == gs.array([True, False]))

# %% [projection]
projected = sphere.projection(off_sphere)
print("Projected:", projected)
print("Belongs after projection:", sphere.belongs(projected))
assert gs.allclose(projected, p)
# A positive radial multiple has the same projection.
assert gs.allclose(sphere.projection(3.0 * off_sphere), p)

# %% [markdown]
# Projection changes the supplied ambient point. On the sphere it normalises
# a non-zero vector. The origin has no unique radial direction. We keep it
# outside this operation's exercise domain.

# %% [batch]
gs.random.seed(310)
samples = sphere.random_point(n_samples=5)
print("Samples:", samples.shape)
print("Membership output:", sphere.belongs(samples).shape)
assert gs.all(sphere.belongs(samples))
fixed_batch = gs.array([[1., 0., 0.], [0., 1., 0.], [0., 0., 1.]])
distances = sphere.metric.dist(p, fixed_batch)
print("Distances from p:", distances)
assert gs.allclose(distances, gs.array([0., gs.pi / 2., gs.pi / 2.]))

# %% [tolerance]
almost = gs.array([1.0 + 1e-7, 0.0, 0.0])
print("Tolerance 1e-6:", sphere.belongs(almost, atol=1e-6))
print("Stricter membership:", sphere.belongs(almost, atol=1e-10))
print("Squared-radius residual:", gs.sum(almost**2) - 1.0)
assert not bool(sphere.belongs(almost, atol=1e-10))

# %% [distance]
q = gs.array([0.0, 1.0, 0.0])
surface_distance = sphere.metric.dist(p, q)
chord_length = gs.linalg.norm(q - p)
print("Surface distance:", surface_distance)
print("Chord length:", chord_length)
assert gs.allclose(surface_distance, gs.pi / 2.0)
assert gs.allclose(chord_length, gs.sqrt(2.0))

# %% [markdown]
# ## Try before reading the solutions
#
# **CB1.1** Add one valid sphere point and one invalid point to a batch.
# Predict the membership output shape.
#
# **CB1.2** Project [3, 4, 0]. Explain which information projection discards.
#
# **CB1.3** Repeat the distance comparison for [1, 0, 0] and [-1, 0, 0].
# Describe why this example needs extra care when selecting a shortest route.

# %% [solutions]
extra = gs.array([[0., -1., 0.], [1., 1., 0.]])
assert gs.all(sphere.belongs(extra) == gs.array([True, False]))
print("CB1.1:", sphere.belongs(extra), sphere.belongs(extra).shape)
print("CB1.2:", sphere.projection(gs.array([3., 4., 0.])))
opposite = -p
print("CB1.3:", sphere.metric.dist(p, opposite), gs.linalg.norm(opposite - p))
assert gs.allclose(sphere.metric.dist(p, opposite), gs.pi)
