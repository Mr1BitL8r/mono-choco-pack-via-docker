# Based on
Main credits go to: https://github.com/Linuturk/mono-choco

# General information
This repository contains **per application** a **folder** for **each Chocolatey nuget package**, that should be build.

Inside of each folder there are files for 
1. Building a Docker container image that also incorporates building the nuget package with Mono and Chocolatey under Linux. 
(*Hint:* Yes, it would have been also  possible to mount a folder as a volume instead of copying the necessary files into the image but that was not the default setup in the example...)

2. Information on how to run a container based on the Docker container image and on how to **push** the **nuget package** to the **Chocolatey repository**.

## Important
1. It is necessary to **adjust** the usual **Chocolatey files**
2. And also the **Dockerfile** (version number)!
