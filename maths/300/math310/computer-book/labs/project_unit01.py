"""Unit 1 project solution. Run as a script from any working directory."""
import os
os.environ["GEOMSTATS_BACKEND"] = "numpy"
import geomstats.backend as gs
from geomstats.geometry.hypersphere import Hypersphere
from scipy.integrate import quad
from charts import north_chart, south_chart, north_inverse, transition, north_jacobian

sphere = Hypersphere(dim=2)
estimates = []
for count in [21, 81]:
    times = gs.linspace(0.0, 1.0, count)
    coordinates = gs.stack([2.0 + times, times / 2.0], axis=-1)
    points = north_inverse(coordinates)
    assert gs.all(sphere.belongs(points))
    assert gs.allclose(north_chart(points), coordinates)
    assert gs.allclose(transition(coordinates), south_chart(points))
    assert gs.allclose(transition(transition(coordinates)), coordinates)
    residual = gs.amax(gs.abs(gs.sum(points**2, axis=-1) - 1.0))
    route_estimate = gs.sum(sphere.metric.dist(points[:-1], points[1:]))
    estimates.append(float(route_estimate))
    print("Samples, shapes:", count, coordinates.shape, points.shape)
    print("Radius residual:", float(residual))
    print("Route estimate:", float(route_estimate))

start_coordinate = gs.array([2.0, 0.0])
start = north_inverse(start_coordinate)
coordinate_velocity = gs.array([1.0, 0.5])
jacobian = north_jacobian(start_coordinate)
velocity = jacobian @ coordinate_velocity
speed = sphere.metric.norm(velocity, start)
assert gs.allclose(velocity, gs.array([-6.0 / 25.0, 1.0 / 5.0, 8.0 / 25.0]))
assert gs.allclose(speed, 1.0 / gs.sqrt(5.0))
assert gs.allclose(
    speed**2, coordinate_velocity @ (jacobian.T @ jacobian) @ coordinate_velocity
)
length, quadrature_error = quad(
    lambda time: 5.0**0.5 / (5.0 + 4.0 * time + 1.25 * time**2),
    0.0, 1.0,
)
endpoint_distance = sphere.metric.dist(points[0], points[-1])
print("Initial velocity and speed:", velocity, float(speed))
print("Integrated route length:", length)
print("Quadrature error estimate:", quadrature_error)
print("Endpoint distance:", float(endpoint_distance))
assert endpoint_distance <= estimates[0] <= estimates[1] <= length + 1e-10
assert abs(estimates[1] - length) < 1e-6

if __name__ == "__main__":
    import matplotlib.pyplot as plt

    figure = plt.figure(figsize=(7, 3), layout="constrained")
    chart_axis = figure.add_subplot(121)
    chart_axis.plot(coordinates[:, 0], coordinates[:, 1], color="#126963")
    chart_axis.set(xlabel="u", ylabel="v", title="North chart")
    chart_axis.grid(alpha=0.2)
    sphere_axis = figure.add_subplot(122, projection="3d")
    sphere_axis.plot(points[:, 0], points[:, 1], points[:, 2], color="#126963")
    sphere_axis.set(xlabel="x", ylabel="y", zlabel="z", title="Sphere route")
    sphere_axis.set_box_aspect((1, 1, 1))
    plt.show()
