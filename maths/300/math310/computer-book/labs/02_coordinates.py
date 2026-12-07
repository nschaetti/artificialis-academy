# %% [markdown]
# # Lab 2 · Coordinates and charts
#
# Compare the angle convention in Unit 1 with the one in Geomstats.
# The local chart functions in charts.py are Academy implementations.
# Run this notebook with its labs directory as the working directory.

# %% [setup]
import os
os.environ["GEOMSTATS_BACKEND"] = "numpy"
import geomstats.backend as gs
from geomstats.geometry.hypersphere import Hypersphere
from charts import upper_inverse, north_chart, south_chart
from charts import north_inverse, transition

sphere = Hypersphere(dim=2)

# %% [angles]
latitude = gs.pi / 6.0
longitude = gs.pi / 4.0
polar = gs.pi / 2.0 - latitude
angles = gs.array([polar, longitude])
p = sphere.spherical_to_extrinsic(angles)
unit_formula = gs.array([
    gs.cos(latitude) * gs.cos(longitude),
    gs.cos(latitude) * gs.sin(longitude),
    gs.sin(latitude),
])
print("Stored angles [polar, azimuth]:", angles)
print("Ambient point:", p)
assert gs.allclose(p, unit_formula)
assert bool(sphere.belongs(p))

# %% [roundtrip]
recovered = sphere.extrinsic_to_spherical(p)
reconstructed = sphere.spherical_to_extrinsic(recovered)
print("Recovered angles:", recovered)
assert gs.allclose(reconstructed, p)

# %% [seam]
circle = Hypersphere(dim=1)
input_angles = gs.array([[3.1], [3.2]])
circle_points = circle.angle_to_extrinsic(input_angles)
principal_angles = circle.extrinsic_to_angle(circle_points)
print("Input:", input_angles[:, 0])
print("Recovered:", principal_angles[:, 0])
print("Small circle distance:", circle.metric.dist(*circle_points))
assert gs.allclose(circle_points,
                   circle.angle_to_extrinsic(principal_angles))
assert gs.allclose(circle.metric.dist(*circle_points), 0.1)

# %% [upper]
uv = gs.array([0.6, 0.0])
upper_point = upper_inverse(uv)
print("Upper-hemisphere point:", upper_point)
assert gs.allclose(upper_point, gs.array([0.6, 0., 0.8]))
assert bool(sphere.belongs(upper_point))

# %% [stereo]
north_uv = north_chart(upper_point)
south_uv = south_chart(upper_point)
print("North and south coordinates:", north_uv, south_uv)
assert gs.allclose(north_uv, gs.array([3., 0.]))
assert gs.allclose(south_uv, gs.array([1. / 3., 0.]))
assert gs.allclose(north_inverse(north_uv), upper_point)
assert gs.allclose(transition(north_uv), south_uv)
assert gs.allclose(transition(south_uv), north_uv)

# %% [chart_batch]
plane_points = gs.array([[0., 0.], [1., 0.], [2., -1.]])
sphere_points = north_inverse(plane_points)
print("Coordinate batch:", plane_points.shape)
print("Surface batch:", sphere_points.shape)
assert gs.all(sphere.belongs(sphere_points))
assert gs.allclose(north_chart(sphere_points), plane_points)

# %% [domains]
for call in [
    lambda: north_chart(gs.array([0., 0., 1.])),
    lambda: transition(gs.array([0., 0.])),
    lambda: upper_inverse(gs.array([1., 0.])),
]:
    try:
        call()
    except ValueError as error:
        print(type(error).__name__, str(error))
    else:
        raise AssertionError("A chart-domain error was expected.")

# %% [markdown]
# ## Try before reading the solutions
#
# **CB2.1** Convert latitude -pi/6 and longitude 3*pi/2 to a sphere point.
# Explain the result using signs of x, y and z.
#
# **CB2.2** Find both stereographic coordinate pairs for [0, 0.8, -0.6].
# Verify the transition and reconstruction.
#
# **CB2.3** Explain why north_inverse([0, 0]) is valid while
# transition([0, 0]) is outside its domain.

# %% [solutions]
result = sphere.spherical_to_extrinsic(
    gs.array([gs.pi / 2. + gs.pi / 6., 3. * gs.pi / 2.])
)
print("CB2.1:", result)
assert gs.allclose(result, gs.array([0., -gs.sqrt(3.) / 2., -0.5]))
test_point = gs.array([0., 0.8, -0.6])
n = north_chart(test_point)
s = south_chart(test_point)
print("CB2.2:", n, s)
assert gs.allclose(n, gs.array([0., 0.5]))
assert gs.allclose(s, gs.array([0., 2.]))
assert gs.allclose(transition(n), s)
print("CB2.3:", north_inverse(gs.zeros(2)))

# %% [chart_plot]
import matplotlib.pyplot as plt
line = gs.linspace(-2., 2., 100)
fig, axes = plt.subplots(1, 2, figsize=(7, 3), layout="constrained")
for value in [-1.0, -0.5, 0.0, 0.5, 1.0]:
    coordinates = gs.stack([line, gs.ones_like(line) * value], axis=-1)
    surface = north_inverse(coordinates)
    axes[0].plot(coordinates[:, 0], coordinates[:, 1], color="#126963")
    axes[1].plot(surface[:, 0], surface[:, 2], color="#126963")
axes[0].set(xlabel="u", ylabel="v", title="Coordinate grid lines")
axes[1].set(xlabel="x", ylabel="z", title="Sphere image, viewed along y")
for axis in axes:
    axis.set_aspect("equal")
    axis.grid(alpha=0.2)
plt.show()
