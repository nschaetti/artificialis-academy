# %% [markdown]
# # Lab 3 · Measure paths and local directions
#
# Construct tangent vectors as path velocities. Later units will develop
# tangent spaces formally. Compare analytic formulas with Geomstats calls.
# charts.py supplies Academy-written coordinate formulas.

# %% [setup]
import os
os.environ["GEOMSTATS_BACKEND"] = "numpy"
import geomstats.backend as gs
from geomstats.geometry.hypersphere import Hypersphere
from charts import north_inverse, north_jacobian
sphere = Hypersphere(dim=2)

# %% [tangent]
p = gs.array([1., 0., 0.])
ambient_vector = gs.array([2., 3., 0.])
tangent = sphere.to_tangent(ambient_vector, base_point=p)
print("Projected tangent:", tangent)
print("Tangent membership:", sphere.is_tangent(tangent, p))
print("Norm:", sphere.metric.norm(tangent, base_point=p))
assert gs.allclose(tangent, gs.array([0., 3., 0.]))
assert bool(sphere.is_tangent(tangent, p))

# %% [pullback]
uv = gs.array([0.5, 0.25])
base_point = north_inverse(uv)
jacobian = north_jacobian(uv)
ambient_metric = sphere.metric.metric_matrix(base_point)
coordinate_metric = jacobian.T @ ambient_metric @ jacobian
expected_metric = 4.0 / (1.0 + gs.sum(uv**2))**2 * gs.eye(2)
print("Ambient metric shape:", ambient_metric.shape)
print("Chart metric:", coordinate_metric)
assert gs.allclose(coordinate_metric, expected_metric)
for column in jacobian.T:
    assert bool(sphere.is_tangent(column, base_point))

# %% [jacobian_check]
step = 1e-5
directions = gs.eye(2)
finite_difference = gs.stack([
    (north_inverse(uv + step * e) - north_inverse(uv - step * e))
    / (2.0 * step)
    for e in directions
], axis=-1)
print("Jacobian discrepancy:",
      gs.amax(gs.abs(finite_difference - jacobian)))
assert gs.allclose(finite_difference, jacobian, atol=1e-8)

# %% [velocity]
coordinate_velocity = gs.array([1.0, -2.0])
surface_velocity = jacobian @ coordinate_velocity
speed_ambient = sphere.metric.norm(surface_velocity, base_point)
speed_chart = gs.sqrt(
    coordinate_velocity @ coordinate_metric @ coordinate_velocity
)
print("Speed, two calculations:", speed_ambient, speed_chart)
assert gs.allclose(speed_ambient, speed_chart)

# %% [latitude]
latitude = gs.pi / 3.0
theta = gs.pi / 2.0 - latitude
point = sphere.spherical_to_extrinsic(gs.array([theta, 0.0]))
# Unit 1 coordinate velocity [longitude', latitude'] = [2, 0].
# Geomstats order is [polar', azimuth'] = [-latitude', longitude'].
angle_velocity = gs.array([0.0, 2.0])
velocity = sphere.tangent_spherical_to_extrinsic(
    angle_velocity, gs.array([theta, 0.0])
)
print("Speed along latitude:", sphere.metric.norm(velocity, point))
assert gs.allclose(sphere.metric.norm(velocity, point), 1.0)

# %% [length]
latitude = gs.pi / 3.0
start = sphere.spherical_to_extrinsic(
    gs.array([gs.pi / 2. - latitude, 0.])
)
finish = sphere.spherical_to_extrinsic(
    gs.array([gs.pi / 2. - latitude, gs.pi / 2.])
)
exact_route_length = gs.cos(latitude) * gs.pi / 2.0
for count in [8, 32, 128]:
    longitude = gs.linspace(0., gs.pi / 2., count + 1)
    angles = gs.stack([
        gs.ones_like(longitude) * (gs.pi / 2. - latitude),
        longitude,
    ], axis=-1)
    route = sphere.spherical_to_extrinsic(angles)
    chord_sum = gs.sum(gs.linalg.norm(route[1:] - route[:-1], axis=-1))
    arc_sum = gs.sum(sphere.metric.dist(route[:-1], route[1:]))
    print(count, float(chord_sum), float(arc_sum))
    assert chord_sum <= arc_sum + 1e-10
    assert arc_sum <= exact_route_length + 1e-10
print("Latitude route:", exact_route_length)
print("Endpoint distance:", sphere.metric.dist(start, finish))
assert sphere.metric.dist(start, finish) < exact_route_length

# %% [geodesic]
p = gs.array([1., 0., 0.])
q = gs.array([0., 1., 0.])
initial_velocity = sphere.metric.log(q, base_point=p)
reached = sphere.metric.exp(initial_velocity, base_point=p)
path = sphere.metric.geodesic(initial_point=p, end_point=q)
times = gs.linspace(0., 1., 5)
path_points = path(times)
print("Log vector:", initial_velocity)
print("Path shape:", path_points.shape)
assert gs.allclose(reached, q)
assert gs.allclose(sphere.metric.norm(initial_velocity, p), gs.pi / 2.)
assert gs.allclose(path_points[0], p)
assert gs.allclose(path_points[-1], q)
assert gs.all(sphere.belongs(path_points))

# %% [markdown]
# ## Try before reading the solutions
#
# **CB3.1** Repeat the local metric check at (0, 0) and at (1, 0).
# Explain the difference between the 3-by-3 ambient matrix and the
# 2-by-2 chart matrix.
#
# **CB3.2** Change the finite-difference step over [1e-2, 1e-4, 1e-6].
# Record errors instead of assuming every smaller step improves them.
#
# **CB3.3** Use a quarter-equator route and compare both segment sums
# with the endpoint distance. Explain which equality is special here.

# %% [solutions]
for coordinate in [gs.array([0., 0.]), gs.array([1., 0.])]:
    j = north_jacobian(coordinate)
    print("CB3.1:", coordinate, j.T @ j)
for h in [1e-2, 1e-4, 1e-6]:
    approximate = gs.stack([
        (north_inverse(uv + h * e) - north_inverse(uv - h * e))
        / (2. * h) for e in gs.eye(2)
    ], axis=-1)
    print("CB3.2:", h, float(gs.amax(gs.abs(approximate - jacobian))))
angle = gs.linspace(0., gs.pi / 2., 17)
equator = gs.stack([gs.cos(angle), gs.sin(angle), gs.zeros_like(angle)], axis=-1)
segment_sum = gs.sum(sphere.metric.dist(equator[:-1], equator[1:]))
print("CB3.3:", segment_sum, sphere.metric.dist(equator[0], equator[-1]))
assert gs.allclose(segment_sum, gs.pi / 2.)

# %% [length_plot]
import matplotlib.pyplot as plt
counts = [4, 8, 16, 32, 64, 128]
errors_chords, errors_arcs = [], []
for count in counts:
    angle = gs.linspace(0., gs.pi / 2., count + 1)
    coordinates = gs.stack([
        gs.ones_like(angle) * gs.pi / 6., angle
    ], axis=-1)
    route = sphere.spherical_to_extrinsic(coordinates)
    chords = gs.sum(gs.linalg.norm(route[1:] - route[:-1], axis=-1))
    arcs = gs.sum(sphere.metric.dist(route[:-1], route[1:]))
    errors_chords.append(float(exact_route_length - chords))
    errors_arcs.append(float(exact_route_length - arcs))
fig, ax = plt.subplots(figsize=(6, 2.8), layout="constrained")
ax.loglog(counts, errors_chords, "o-", color="#126963", label="Chord sum error")
ax.loglog(counts, errors_arcs, "s--", color="#aa5135", label="Arc sum error")
ax.set(xlabel="Number of segments", ylabel="Absolute length error")
ax.grid(alpha=0.25)
ax.legend(frameon=False)
plt.show()
