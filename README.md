# camhub-realsense-d415

CamHub plugin for the Intel RealSense D415. It runs the ROS 2 `realsense2_camera`
node in a Docker container.

- `manifest.yaml`: camera manifest for the [CamHub registry](https://github.com/ThomasDuvinage/camhub-rust/tree/master/registry) (validated in CI).
- `Dockerfile`: ROS 2 Humble with librealsense and `realsense2_camera`.
- `docker-compose.yml`: run it locally (`docker compose up --build`). Needs a D415 on USB;
  the container is privileged and uses host networking.

## Releasing

Set `version` and `docker_image` in `manifest.yaml`, then tag `vX.Y.Z`. The release workflow pushes
`ghcr.io/thomasduvinage/camhub-realsense-d415:X.Y.Z`. Until the camera is listed, its run summary
has a link that opens the registry pull request.
