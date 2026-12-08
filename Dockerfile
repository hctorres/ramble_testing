# Pinned: Ramble's bundled Spack fails on Python 3.15 (re.Scanner change)
FROM docker.io/library/python:3.14

WORKDIR /usr/src/

###############################################################################
# Setup Ramble
###############################################################################
# Clone the ramble repo
RUN git clone --depth 1 -c feature.manyFiles=true https://github.com/Ramble-Project/ramble.git

# Install the requirements
RUN pip install --no-cache-dir -r ./ramble/requirements.txt

# Put ramble on the PATH for every command, including non-interactive ones
ENV PATH="/usr/src/ramble/bin:${PATH}"

# Set up the full Ramble environment in every interactive shell
RUN echo '. /usr/src/ramble/share/ramble/setup-env.sh' >> /root/.bashrc

###############################################################################
# Run
###############################################################################
CMD [ "bash" ]
