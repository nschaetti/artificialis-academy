"""Course-written charts used alongside Geomstats 2.8.0.

Sphere inputs are unit-sphere points, checked with sphere.belongs by callers.
The last array axis stores point coordinates. Leading axes are batch axes.
These functions implement the formulas derived in Unit 1.
"""
import geomstats.backend as gs


def upper_inverse(uv):
    """Map the open unit disk to the open upper hemisphere."""
    uv = gs.array(uv)
    radius_squared = gs.sum(uv**2, axis=-1)
    if gs.any(radius_squared >= 1.0):
        raise ValueError("Upper chart requires u**2 + v**2 < 1.")
    height = gs.sqrt(1.0 - radius_squared)
    return gs.concatenate([uv, height[..., None]], axis=-1)


def north_chart(point):
    """Project a unit-sphere point from the north pole to z=0."""
    point = gs.array(point)
    denominator = 1.0 - point[..., 2]
    if gs.any(denominator <= 0.0):
        raise ValueError("North-pole projection excludes z=1.")
    return point[..., :2] / denominator[..., None]


def south_chart(point):
    """Project a unit-sphere point from the south pole to z=0."""
    point = gs.array(point)
    denominator = 1.0 + point[..., 2]
    if gs.any(denominator <= 0.0):
        raise ValueError("South-pole projection excludes z=-1.")
    return point[..., :2] / denominator[..., None]


def north_inverse(uv):
    """Map plane coordinates to the sphere with its north pole removed."""
    uv = gs.array(uv)
    radius_squared = gs.sum(uv**2, axis=-1)
    numerator = gs.concatenate(
        [2.0 * uv, (radius_squared - 1.0)[..., None]], axis=-1
    )
    return numerator / (1.0 + radius_squared)[..., None]


def transition(uv):
    """Change from the north chart to the south chart on their overlap."""
    uv = gs.array(uv)
    radius_squared = gs.sum(uv**2, axis=-1)
    if gs.any(radius_squared == 0.0):
        raise ValueError("The chart overlap excludes the coordinate origin.")
    return uv / radius_squared[..., None]


def north_jacobian(uv):
    """Return the 3-by-2 Jacobian of north_inverse at one coordinate pair."""
    u, v = gs.array(uv)
    denominator = 1.0 + u**2 + v**2
    column_u = gs.array(
        [2.0 * (denominator - 2.0 * u**2), -4.0 * u * v, 4.0 * u]
    )
    column_v = gs.array(
        [-4.0 * u * v, 2.0 * (denominator - 2.0 * v**2), 4.0 * v]
    )
    return gs.stack([column_u, column_v], axis=-1) / denominator**2
