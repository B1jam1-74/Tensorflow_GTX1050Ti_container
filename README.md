# Tensorflow_GTX1050Ti_container
 
## Install dependencies

You need to install the NVIDIA drivers for the GTX1050Ti, here is how to do it on fedora server 44 :

```bash
# Install RPM Fusion repos
sudo dnf config-manager --set-enabled rpmfusion-nonfree-updates
sudo dnf install akmod-nvidia-580xx xorg-x11-drv-nvidia-580xx-cuda kernel-devel kernel-headers

# Force the kernel module build and verify before rebooting
sudo akmods --force --kernels "$(uname -r)"
modinfo -k "$(uname -r)" -F version nvidia

# Verify the NVIDIA driver
sudo reboot
nvidia-smi
```

You should get something like this :

```bash
Sat Jul 18 20:24:26 2026       
+-----------------------------------------------------------------------------------------+
| NVIDIA-SMI 580.173.02             Driver Version: 580.173.02     CUDA Version: 13.0     |
+-----------------------------------------+------------------------+----------------------+
| GPU  Name                 Persistence-M | Bus-Id          Disp.A | Volatile Uncorr. ECC |
| Fan  Temp   Perf          Pwr:Usage/Cap |           Memory-Usage | GPU-Util  Compute M. |
|                                         |                        |               MIG M. |
|=========================================+========================+======================|
|   0  NVIDIA GeForce GTX 1050 Ti     Off |   00000000:01:00.0 Off |                  N/A |
| 29%   36C    P8            N/A  /   75W |       5MiB /   4096MiB |      0%      Default |
|                                         |                        |                  N/A |
+-----------------------------------------+------------------------+----------------------+

+-----------------------------------------------------------------------------------------+
| Processes:                                                                              |
|  GPU   GI   CI              PID   Type   Process name                        GPU Memory |
|        ID   ID                                                               Usage      |
|=========================================================================================|
|  No running processes found                                                             |
+-----------------------------------------------------------------------------------------+
```

## Install Docker

You need to install Docker to run the container, here is how to do it on fedora server 44 :

```bash
# Add docker repository and install it
sudo dnf -y install dnf-plugins-core
sudo dnf config-manager --add-repo https://download.docker.com/linux/fedora/docker-ce.repo
sudo dnf install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# Enable and start docker
sudo systemctl start docker
sudo systemctl enable docker

# Add docker to your user
sudo usermod -aG docker $USER
```

## Run the container

```bash
docker compose up -d
```

## Access the container

In order to access the container you need to grab the token displayed in the logs.

```bash
docker compose logs -f jupyter
```

Look for the line like this one:

```
To access the server, open this file in a browser:
file:///root/.local/share/jupyter/runtime/jpserver-1-open.html
Or copy and paste one of these URLs:
http://27f13d139f8f:8888/tree?token=fd9af7ba238ccacf867abe66426b90cef84ed0b172635dcc
http://127.0.0.1:8888/tree?token=fd9af7ba238ccacf867abe66426b90cef84ed0b172635dcc
```

Then copy and paste the URL in your browser (don't forget to change the IP to the one of your server if you're not on the same machine).

