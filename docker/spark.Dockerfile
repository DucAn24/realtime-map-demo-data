FROM apache/spark:4.0.0-python3

USER root

# Copy requirements file
COPY requirements.txt /tmp/requirements.txt

# Install Python packages
RUN pip install --no-cache-dir -r /tmp/requirements.txt

# Create directories for jobs and scripts
RUN mkdir -p /opt/spark-jobs /opt/scripts

WORKDIR /opt/spark
