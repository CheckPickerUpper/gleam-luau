import roblox/types.{type CFrame, type Vector3}

/// Constructs a `CFrame` at `(x, y, z)` with identity rotation.
@external(javascript, "roblox:call:CFrame", "new")
pub fn new(x x: Float, y y: Float, z z: Float) -> CFrame

/// Returns the identity `CFrame` at the origin with zero rotation.
@external(javascript, "roblox:call:CFrame", "new")
pub fn identity() -> CFrame

/// Constructs a `CFrame` positioned at `position`.
@external(javascript, "roblox:call:CFrame", "new")
pub fn at(position: Vector3) -> CFrame

/// Constructs a `CFrame` at `at` oriented toward `target`.
@external(javascript, "roblox:call:CFrame", "lookAt")
pub fn look_at(at at: Vector3, look_at target: Vector3) -> CFrame

/// Constructs a rotation-only `CFrame` from Euler angles in radians.
@external(javascript, "roblox:call:CFrame", "Angles")
pub fn angles(rx rx: Float, ry ry: Float, rz rz: Float) -> CFrame

/// Constructs a rotation `CFrame` from XYZ Euler angles in radians.
@external(javascript, "roblox:call:CFrame", "fromEulerAnglesXYZ")
pub fn from_euler_angles_xyz(rx rx: Float, ry ry: Float, rz rz: Float) -> CFrame

/// Constructs a rotation `CFrame` from YXZ Euler angles in radians.
@external(javascript, "roblox:call:CFrame", "fromEulerAnglesYXZ")
pub fn from_euler_angles_yxz(rx rx: Float, ry ry: Float, rz rz: Float) -> CFrame

/// Constructs a rotation `CFrame` from orientation angles in radians (YXZ order).
@external(javascript, "roblox:call:CFrame", "fromOrientation")
pub fn from_orientation(rx rx: Float, ry ry: Float, rz rz: Float) -> CFrame

/// Constructs a rotation `CFrame` rotated by `angle` radians around `axis`.
@external(javascript, "roblox:call:CFrame", "fromAxisAngle")
pub fn from_axis_angle(axis: Vector3, angle: Float) -> CFrame

/// Composes two `CFrame` transformations.
@external(javascript, "roblox:op", "mul")
pub fn mul(left left: CFrame, right right: CFrame) -> CFrame

/// Transforms `point` from local space into `cframe` space.
@external(javascript, "roblox:op", "mul")
pub fn transform_point(cframe: CFrame, point: Vector3) -> Vector3

/// Translates `cframe` in world space by `offset`.
@external(javascript, "roblox:op", "add")
pub fn add(cframe: CFrame, offset: Vector3) -> CFrame

/// Translates `cframe` in world space by the negation of `offset`.
@external(javascript, "roblox:op", "sub")
pub fn sub(cframe: CFrame, offset: Vector3) -> CFrame

/// Returns the translation `Position` component of a `CFrame`.
@external(javascript, "roblox:get", "Position")
pub fn position(cframe: CFrame) -> Vector3

/// Returns the `X` translation coordinate of a `CFrame`.
@external(javascript, "roblox:get", "X")
pub fn x(cframe: CFrame) -> Float

/// Returns the `Y` translation coordinate of a `CFrame`.
@external(javascript, "roblox:get", "Y")
pub fn y(cframe: CFrame) -> Float

/// Returns the `Z` translation coordinate of a `CFrame`.
@external(javascript, "roblox:get", "Z")
pub fn z(cframe: CFrame) -> Float

/// Returns the forward-facing unit direction of a `CFrame`.
@external(javascript, "roblox:get", "LookVector")
pub fn look_vector(cframe: CFrame) -> Vector3

/// Returns the right-facing unit direction of a `CFrame`.
@external(javascript, "roblox:get", "RightVector")
pub fn right_vector(cframe: CFrame) -> Vector3

/// Returns the upward-facing unit direction of a `CFrame`.
@external(javascript, "roblox:get", "UpVector")
pub fn up_vector(cframe: CFrame) -> Vector3

/// Returns a copy of `cframe` with its position zeroed and rotation preserved.
@external(javascript, "roblox:get", "Rotation")
pub fn rotation(cframe: CFrame) -> CFrame

/// Returns the inverse of a `CFrame`.
@external(javascript, "roblox:method", "Inverse")
pub fn inverse(cframe: CFrame) -> CFrame

/// Interpolates from `a` toward `b` by `alpha`.
@external(javascript, "roblox:method", "Lerp")
pub fn lerp(from a: CFrame, to b: CFrame, alpha alpha: Float) -> CFrame

/// Transforms `other` from the local space of `cframe` into world space.
@external(javascript, "roblox:method", "ToWorldSpace")
pub fn to_world_space(cframe cframe: CFrame, relative other: CFrame) -> CFrame

/// Transforms `other` from world space into the local space of `cframe`.
@external(javascript, "roblox:method", "ToObjectSpace")
pub fn to_object_space(cframe cframe: CFrame, world other: CFrame) -> CFrame

/// Transforms a local `point` into world space using `cframe`.
@external(javascript, "roblox:method", "PointToWorldSpace")
pub fn point_to_world_space(cframe: CFrame, point: Vector3) -> Vector3

/// Transforms a world `point` into the local space of `cframe`.
@external(javascript, "roblox:method", "PointToObjectSpace")
pub fn point_to_object_space(cframe: CFrame, point: Vector3) -> Vector3

/// Rotates a local direction `vector` into world space using `cframe`.
@external(javascript, "roblox:method", "VectorToWorldSpace")
pub fn vector_to_world_space(cframe: CFrame, vector: Vector3) -> Vector3

/// Rotates a world direction `vector` into the local space of `cframe`.
@external(javascript, "roblox:method", "VectorToObjectSpace")
pub fn vector_to_object_space(cframe: CFrame, vector: Vector3) -> Vector3

/// Returns the XYZ Euler angles of `cframe` in radians.
@external(javascript, "roblox:method_tuple", "ToEulerAnglesXYZ")
pub fn to_euler_angles_xyz(cframe: CFrame) -> #(Float, Float, Float)

/// Returns the YXZ Euler angles of `cframe` in radians.
@external(javascript, "roblox:method_tuple", "ToEulerAnglesYXZ")
pub fn to_euler_angles_yxz(cframe: CFrame) -> #(Float, Float, Float)

/// Returns the orientation angles of `cframe` in radians (YXZ order).
@external(javascript, "roblox:method_tuple", "ToOrientation")
pub fn to_orientation(cframe: CFrame) -> #(Float, Float, Float)
