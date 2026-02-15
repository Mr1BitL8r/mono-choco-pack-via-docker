# Based on
Main credits go to: https://github.com/Linuturk/mono-choco

# Packaging and pushing the nuget package
## 1. Generating the new nuget package

1. Please adjust the Chocolatey files as mentioned in ./synology-note-station-client/README.md
2. Please adjust the Dockerfile with the correct version
3. Build the Docker container, which also directly creates the *.nupkg file, e.g. via docker-compose:
    ```bash
    docker-compose build
    ```


## 2. Pushing the new nuget package to Chocolatey repository
You will still need to push the newly generated nuget package to the Chocolatey repository from within the container, for doing so please perform the following steps.

1. Create a container from the newly created container image with the correct working directory already set:

    ```bash
    docker run --rm -w /opt/choco -ti --entrypoint /bin/bash mr1bitl8r/mono-choco-pack-synology-note-station-client:latest
    ```

2. In the container set the Chocolatey API key for being able to push to the repository, hint replace "<YOUR-API-KEY>" with your API key, which you can generate/see at https://community.chocolatey.org/account
    ```bash
    choco apikey --key <YOUR-API-KEY> --source https://push.chocolatey.org/
    ```

3. Push the nuget package:
    ```bash
    choco push -vd --timeout 30 synology-note-station-client.${VERSION}.nupkg
    ```
