# sshd-enable — companion unit that enables sshd at boot.
#
# Alpine ships sshd's OpenRC init script in `openssh-server-common-openrc`
# but leaves it unenabled. An image that wants SSH on the booted device adds
# `sshd-enable` to its artifacts; runtime_deps pulls in the server and its
# init script, and `services = [...]` bakes the runlevel symlink into this
# unit's apk. The init script generates per-device host keys on first start.
#
# Same pattern as docker-enable.star.

unit(
    name = "sshd-enable",
    version = "0.1.0",
    description = "Enables sshd at boot (default runlevel) on top of openssh-server.",
    license = "Apache-2.0",
    # The init script is needed at build time so the service symlink can be
    # verified, and at runtime so it resolves.
    deps = ["openssh-server-common-openrc"],
    runtime_deps = ["openssh-server", "openssh-server-common-openrc"],
    services = ["sshd"],
    container = "toolchain-musl",
    container_arch = "target",
)
