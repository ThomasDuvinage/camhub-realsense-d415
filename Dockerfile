FROM ros:humble-perception

ENV ROS_DISTRO=humble
ENV WS_DIR=/ros2_ws

WORKDIR ${WS_DIR}

SHELL ["/bin/bash", "-c"]

ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y \
        build-essential \
        cmake \
        git \
        software-properties-common && \
    rm -rf /var/lib/apt/lists/*

RUN apt-get update && \
    apt-get install -y \
        ros-${ROS_DISTRO}-librealsense2* \
        ros-${ROS_DISTRO}-realsense2-* && \
    rm -rf /var/lib/apt/lists/*

RUN apt-get update && \
    apt-get install -y \
        ros-${ROS_DISTRO}-rmw-cyclonedds-cpp \
        ros-${ROS_DISTRO}-rviz2 && \
    rm -rf /var/lib/apt/lists/*

RUN mkdir -p ${WS_DIR}/src

RUN echo "source /opt/ros/${ROS_DISTRO}/setup.bash" >> /root/.bashrc

ENTRYPOINT ["/bin/bash", "-c"]

CMD ["source /opt/ros/humble/setup.bash && ros2 launch realsense2_camera rs_launch.py"]
