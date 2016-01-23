# Running Flask

At this point, you should have a Unikernel booting up and running the Python "Hello World"
example. Now our goal is to:

* Build a Python environment with the modules we need
* Include that environment in our unikernel
* Setup networking

Building the Python environment is fairly straight forward. Using the same version of Python 
as your Unikernel (probably 3.5.1) create a virtual environment and install any packages 
you'd like available to your Unikernel. In this case we're just installing Flask.

```bash
  pyvenv-3.5 helloworld-env
  source helloworld-env/bin/activate
  pip install flask
```

To include this environment in the Unikernel, we want to build an ISO containing our site
packages. We will end up mounting this ISO inside the Unikernel. Just like we did for 
the static Python build.

```bash
  genisoimage -r -o py3env.iso helloworld-env/lib/python3.5/site-packages
```

Setting up networking requires us to create a TAP device. This will let the host machine
pass traffic to our Unikernel. We'll setup 10.0.120.100, and then our Unikernel will
listen on 10.0.120.101.

```bash
  sudo ip tuntap add tap0 mode tap
  sudo ip addr add 10.0.120.100/24 dev tap0
  sudo ip link set dev tap0 up
```

We will avoid doing anything special for our Flask application. Just a basic example will
be enough for now.

```python
  # main.py
  from flask import Flask
  app = Flask(__name__)


  @app.route("/")
  def hello():
      return "Hello World!"


  if __name__ == "__main__":
      app.run(host='0.0.0.0')
```

Now we are able to start our Unikernel. The following script should be familiar. We are
following the steps from the README.md file from earlier. However we also setup networking
and mount our Python environment in the site-packages directory that our Unikernel sees.

```bash
  #!/bin/sh

  PATH=/home/rday/Development/os/rump/qemu/bin:$PATH:/home/rday/Development/os/rump/rumprun/app-tools

  cython --embed -v -3 -Werror main.py
  x86_64-rumprun-netbsd-gcc main.c -o main.o \
    -I../Python-3.5.1/pythondist/include/python3.5m \
    -L../Python-3.5.1/pythondist/lib \
    -lpython3.5m -lutil -lm -lz -lssl -lcrypto
  
  rumprun-bake hw_virtio main.bin main.o

  rumprun qemu -i \
	-I if,vioif,'-net tap,ifname=tap0,script=no'\
        -W if,inet,static,10.0.120.101/24 \
	-b ../../python.iso,/python/lib/python3.5 \
	-b ../../stubetc.iso,/etc \
	-b py3env.iso,/python/lib/python3.5/site-packages \
	-e PYTHONHOME=/python main.bin
```

Give it a shot. Run the script, and visit http://10.0.120.101:5000. You should get the
"Hello World" message to pop up!