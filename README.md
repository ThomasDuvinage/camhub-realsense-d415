# camhub-realsense-d415

CamHub plugin for the Intel RealSense D415. It runs the ROS 2 `realsense2_camera`
node in a Docker container.

- `manifest.yaml`: CamHub driver manifest (validated in CI).
- `Dockerfile`: ROS 2 Humble with librealsense and `realsense2_camera`.
- `docker-compose.yml`: run it locally (`docker compose up --build`). Needs a D415 on USB;
  the container is privileged and uses host networking.

## Releasing

Tag `vX.Y.Z`. The release workflow pushes `ghcr.io/thomasduvinage/camhub-realsense-d415:X.Y.Z`
and prints the `ref` and `image` values for a CameraHub registry entry in the job summary.
