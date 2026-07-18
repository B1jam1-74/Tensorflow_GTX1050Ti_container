FROM tensorflow/tensorflow:2.16.1-gpu-jupyter

WORKDIR /tf/workspace

COPY requirements.txt .
RUN pip install -q -r requirements.txt

EXPOSE 8888

