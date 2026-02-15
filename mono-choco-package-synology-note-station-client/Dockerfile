FROM linuturk/mono-choco
# FROM mr1bitl8r/mono-choco

ENV PACKAGE=synology-note-station-client
ENV VERSION=2.2.5.804

WORKDIR /opt/choco

# Copy our package files into the container
COPY ${PACKAGE} /opt/choco

# Check the files that were copied
RUN ls -R /opt/choco

# Check our version
RUN choco --version

# Pack the nupkg
RUN choco pack -vd /opt/choco/${PACKAGE}.nuspec --outputdirectory /opt/choco

# Example push command
#RUN choco push -vd --timeout 30 /opt/choco/${PACKAGE}.${VERSION}.nupkg
