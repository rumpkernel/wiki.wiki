# A Flask Unikernel

This tutorial will cover the following topics:

* Building a Python environment containing our modules
* Setting up networking for communication
* Including that environment in our unikernel

For this tutorial you will need to know the locations of a few files. To make things easier, begin in the rumprun-packages/python3 directory. Make sure you have completed a proper build and verified the example from the README file works.

### Building the environment

Building the Python environment is fairly straight forward. You will need to create a [Python Virtual Environment](https://docs.python.org/3/library/venv.html) running the same version of Python as your Unikernel (probably 3.5.1). Activate this environment and use pip to install any packages you require. For this tutorial, the only package we need is Flask.

```bash
  pyvenv-3.5 tutorial-env
  source tutorial-env/bin/activate
  pip install flask
```

With Flask installed, we need to create our *main* module. Just like the readme instructs us to do. Our module will be very simple for this tutorial.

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

To include all your requirements in the Unikernel, you will need to generate an ISO containing the installed packages and the main module. This ISO will be mounted inside the Unikernel (just the same as package readme).

```bash
  genisoimage -r -o py3env.iso main.py tutorial-env/lib/python3.5/site-packages
```

### Networking

Setting up networking requires a TAP device. This will let the host machine pass traffic to your Unikernel. Setup the IP address 10.0.120.100. Your Unikernel will listen on 10.0.120.101.

```bash
  sudo ip tuntap add tap0 mode tap
  sudo ip addr add 10.0.120.100/24 dev tap0
  sudo ip link set dev tap0 up
```

### Building the Unikernel

Now you are able to start the Unikernel. Refer to the README for further details. You should already have a baked python.bin available. Using rumprun's arguments, launch the rumprun Unikernel with the generated ISO and the proper network settings.

```bash
  rumprun kvm -i \
	-I if,vioif,'-net tap,ifname=tap0,script=no' \
        -W if,inet,static,10.0.120.101/24 \
	-b ../images/python.iso,/python/lib/python3.5 \
	-b ../images/stubetc.iso,/etc \
	-b py3env.iso,/python/lib/python3.5/site-packages \
	-e PYTHONHOME=/python \
        -- ../examples/python.bin -m mymain
```

Give it a shot. Run the script, and visit http://10.0.120.101:5000. You should get the
"Hello World" message to pop up!