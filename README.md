# nats-docker

[![License][License-Image]][License-Url]

This repository contains the build files for the official [NATS server Docker images].
If you just want to run NATS server, head over to [Docker Hub] instead. You don't need
this repository.

The rest of this README is for image maintainers.

## Directory structure

The directory structure is organized by NATS server release, with a separate directory
for each version. Each release includes several base image variants, such as
Linux scratch and Windows Nano Server.

```
nats-docker/
├── 2.9.x
│   ├── image variant 1
└───└── image variant 2
├── 2.10.x
│   ├── image variant 1
└───└── image variant 2
```

For the most part, image variant Dockerfiles will download the official NATS
server [release binaries] when building the server image and `COPY` a default
configuration file.

The Linux scratch image is a bit different: it copies the server binary from the
Alpine image because the scratch images don't include any tools for downloading
or extracting binaries.

## Updating NATS server version

First, publish a new NATS server git tag and ensure that the
[release binaries] and the `SHA256SUMS` file are ready to download.

Next, run the command below. This will update the version and hash of the NATS
server. If this is a patch release, it will update the existing directory.
However, if it is a minor or major version, it will create the new directory
(if required) from the latest minor version.

```
usage: ./update.py <server version>
       ./update.py 2.10.0
```

You can check what changed with `git diff`.

## Manual updates

This script doesn't update everything. Depending on your needs, you may also want to update the following:

- The Ubuntu host version used for CI.
- The Windows host versions used for CI.
- The Alpine version

Once you've updated everything that needs updating, submit a PR to this repo
and make sure all CI checks pass.

## Publishing on Docker Hub

To publish your changes to Docker Hub, head over to
[docker-library/official-images]. You'll need to update the [NATS IMF] file.

IMF stands for Internet Message Format. It's the format that Docker chose to
declare images, instead of something like YAML.

You'll need to update the Git commit referenced in this file.

```
GitCommit: 710f0ed18645d78e97fa7fd8cdf9b80dbe936eb6
```

Also useful to know when testing changes that haven't yet merged into your PR in
nats-io/nats-docker: you can tell Docker to pull a commit from a different
branch like this.

```
GitFetch: refs/heads/mybranch
GitCommit: 710f0ed18645d78e97fa7fd8cdf9b80dbe936eb6
```

Docker images will be built in the order they're specified in the IMF file.
This detail is very important because Windows images and the scratch image
depend on this behavior. Nano Server images must be built after Server Core
images. Scratch must be built after Alpine.

```
Tags: 2.1.0-windowsservercore-1809, windowsservercore-1809
Architectures: windows-amd64
Directory: 2.1.0/windowsservercore-1809
Constraints: windowsservercore-1809

Tags: 2.1.0-nanoserver-1809, nanoserver-1809
Architectures: windows-amd64
Directory: 2.1.0/nanoserver-1809
Constraints: nanoserver-1809, windowsservercore-1809
```

Image names should follow the same naming conventions as the other official images.
Make sure they are consistent with existing names. For example,
it should be `2.1.0-windowsservercore-1809`, not `2.1.0-windowsservercore1809`,
not `2.1.0-servercore-1809`.

[Docker Hub]: https://hub.docker.com/_/nats
[docker-library/official-images]: https://github.com/docker-library/official-images
[License-Image]: https://img.shields.io/badge/License-Apache2-blue.svg
[License-Url]: https://www.apache.org/licenses/LICENSE-2.0
[nats IMF]: https://github.com/docker-library/official-images/blob/master/library/nats
[NATS server Docker images]: https://hub.docker.com/_/nats
[release binaries]: https://github.com/nats-io/nats-server/releases
