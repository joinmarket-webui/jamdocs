# Installation

Jam comes packaged with the following full-node solutions:

- [Umbrel](#with-umbrel)
- [RaspiBlitz](#with-raspiblitz)
- [MyNode](#with-mynode)
- [Start9](#with-start9)
- [RaspiBolt](#with-raspibolt)

You should be able to install Jam with one click if you are running any of the
above. 
Except for RaspiBolt, where you'll need to use the command line.

You can also do a [manual installation](#manual-installation).

---

## Install as a Package

The easiest way to install Jam is to install it as a package.

!!! info
    Please understand the trade-offs you are making when installing Jam as a
    package. Make sure to verify the integrity and authenticity of the node
    software you are running. And, if possible, [verify the Jam
    installation][verification] yourself.

[verification]: verification.md

### ...with Umbrel

Jam can be installed directly from the [Umbrel](https://umbrel.com/) app store:

- Open the interface of your Umbrel node <br/> (type `umbrel.local` in your browser)
- Find "Jam" in the Umbrel app store
- Click install
- Done!

### ...with RaspiBlitz

Jam can be installed directly from the [Raspiblitz](https://github.com/raspiblitz/raspiblitz) WebUI since RaspiBlitz v1.9.0.

Alternatively you can install Jam via the command line, since RaspiBlitz v1.7.2 and up. To install it, exit the RaspiBlitz menu and run:

```sh
patch
config.scripts/bonus.joinmarket-webui.sh on
```

To get information on how to connect to Jam run:

```sh
config.scripts/bonus.joinmarket-webui.sh menu
```

### ...with MyNode

Jam can be installed directly from the [MyNode](https://mynodebtc.com/) Marketplace:

- Open the interface of your MyNode device <br/>(type `mynode.local` in your browser)
- Find "Jam" in the Markplace <br/>(Note: the JoinMarket app must also be installed)
- Click install
- Done!

### ...with Start9

Jam can be installed directly from the [Start9](https://start9.com/) Marketplace:

- Open the interface on EmbassyOS <br/> (type your personalized embassy address similar to `embassy-example-example.local` in your browser)
- Find "Jam" in the Start9 [Marketplace](https://marketplace.start9.com/)
- Click install
- Done!

### ...with RaspiBolt

See the RaspiBolt [guide](https://raspibolt.org/docs/bonus/bitcoin/Jam/) for detailed instructions.

---

## Manual Installation

Jam uses [JoinMarket NG][jm-ng] as its backend. There are three ways to set up
Jam manually:

1. [Run the standalone docker image](#with-docker-image) (easiest)
2. [Connect Jam to a local JoinMarket NG instance](#connecting-to-a-local-joinmarket-ng-instance)
3. [Connect Jam to a remote JoinMarket NG instance](#connecting-to-a-remote-joinmarket-ng-instance)

All these methods have benefits and drawbacks. One method is easy, but you
have less control. Others give you more flexibility, but require several
manual steps. Choose the method that works best for you.
The rule of thumb is: Always prefer to build and verify the applications
locally yourself if you have the necessary technical skills to do so.

[jm-ng]: https://github.com/joinmarket-ng/joinmarket-ng

### ...with docker image

Using docker is the easiest way to run JoinMarket NG with Jam.
However, a disadvantage is that you have to trust the developers and it is
rather difficult to verify the authenticity.

Prerequisites:

- Bitcoin Core
- docker

The official [Jam standalone docker image][jam-docker-standalone]
is already bundled with JoinMarket NG and Tor. It takes care of starting all
subservices (wallet daemon, orderbook watcher, etc.) and everything works
out-of-the-box.

[jam-docker-standalone]: https://github.com/joinmarket-webui/jam-docker/pkgs/container/jam-standalone-ng

If you are connecting to a remote Bitcoin Core node, run:
```sh
docker run --rm --interactive --tty \
        --env BITCOIN__RPC_URL="http://IP_OF_HOST_RUNNING_BITCOIN_CORE:RPC_PORT_OF_BITCOIN_CORE" \
        --env BITCOIN__RPC_USER="BTC_RPC_USERNAME" \
        --env BITCOIN__RPC_PASSWORD="****************" \
        --env APP_USER="JAM_USERNAME" \
        --env APP_PASSWORD="****************" \
        --env REMOVE_LOCK_FILES="true" \
        --volume jmdatadir:/root/.joinmarket-ng \
        --publish "127.0.0.1:8080:80" \
        ghcr.io/joinmarket-webui/jam-standalone-ng:${jam_version}
```

If you are connecting to a local Bitcoin Core node, use the above command but
add param `--add-host=host.docker.internal:host-gateway` and use
`host.docker.internal` as the host in `BITCOIN__RPC_URL`.

After starting the container, Jam can be accessed by visiting
`http://localhost:8080` in your browser.

Make sure to replace the above dummy values for IP, port, RPC username, and RPC
password with values appropriate to your setup. For example:

```sh
docker run --rm --interactive --tty \
        --env BITCOIN__RPC_URL="http://192.168.1.1:8332" \
        --env BITCOIN__RPC_USER="bitcoin" \
        --env BITCOIN__RPC_PASSWORD="n5a___YOUR_RPC_PASSWORD___yNA" \
        --env APP_USER="jam" \
        --env APP_PASSWORD="AvQ___YOUR_APP_PASSWORD___iCw" \
        --env REMOVE_LOCK_FILES="true" \
        --volume jmdatadir:/root/.joinmarket-ng \
        --publish "127.0.0.1:8080:80" \
        ghcr.io/joinmarket-webui/jam-standalone-ng:${jam_version}
```

Please use your password manager or something like `openssl rand -base64 32` to
generate strong passwords.

Any JoinMarket NG setting can be passed as an environment variable named
`SECTION__KEY`, e.g. `TAKER__MAX_CJ_FEE_ABS` for `max_cj_fee_abs` in the
`[taker]` section. See the JoinMarket NG [config template][jm-ng-config] for
all available settings.

[jm-ng-config]: https://github.com/joinmarket-ng/joinmarket-ng/blob/main/jmcore/src/jmcore/data/config.toml.template


### ...connecting to a local JoinMarket NG instance

Prerequisites:

- Bitcoin Core (or a Neutrino service)
- Tor
- JoinMarket NG
- [docker](#option-1-run-jam-via-docker) or [node & npm](#option-2-run-jam-via-npm)

If you have [successfully installed JoinMarket NG][jm-ng-install-docs] and
[configured Bitcoin and Tor][jm-ng-setup-docs], start the wallet daemon
`jmwalletd` and the orderbook watcher. Both are part of the default
installation.

```sh
source ~/.joinmarket-ng/activate.sh
jmwalletd
```

```sh
source ~/.joinmarket-ng/activate.sh
jm-orderbook-watcher
```

By default, `jmwalletd` listens on `https://127.0.0.1:28183` and the orderbook
watcher on `http://127.0.0.1:8000`. On first start, `jmwalletd` generates a
self-signed TLS certificate in `~/.joinmarket-ng/ssl/`.

!!! info
    Keep both services bound to `127.0.0.1` (the default) to not expose them to
    your local network.

It is recommended to install both services as system services, e.g. via
`systemd` (see section below on installing services). Also, see your
`~/.joinmarket-ng/config.toml` config file and adapt the values to your needs.
It is generally advised to leave all settings at their default values. The
commands on this page all use the standard values (e.g. for ports).

[jm-ng-install-docs]: https://github.com/joinmarket-ng/joinmarket-ng/blob/main/docs/install.md
[jm-ng-setup-docs]: https://github.com/joinmarket-ng/joinmarket-ng/blob/main/docs/setup.md


!!! info
    Please make sure to provide values for the config variables `max_cj_fee_abs`
    and `max_cj_fee_rel` in the `[taker]` section of `config.toml`. Set them to
    values you feel comfortable with.

Once `jmwalletd` and the orderbook watcher are running, the last thing to do is
to launch Jam. You can either run the docker image, or download the source code
and run it via npm.

#### Option 1: run Jam via docker

The docker container uses the host network, so it can reach the services bound
to `127.0.0.1`:

```sh
docker run --rm --interactive --tty \
        --network host \
        --env JAM_JMWALLETD_HOST="localhost" \
        --env JAM_JMWALLETD_API_PORT="28183" \
        --env JAM_JMOBWATCH_PORT="8000" \
        ghcr.io/joinmarket-webui/jam-ui-only:${jam_version}
```

When successful, Jam can be accessed by visiting `http://localhost` in your
browser.

#### Option 2: run Jam via npm

Requires a recent version of node and npm (see `engines` in Jam's
`package.json`).

```sh
git clone https://github.com/joinmarket-webui/jam.git --branch ${jam_version} --depth=1
cd jam/
npm install
JAM_BACKEND=joinmarket-ng npx vite
```

When successful, Jam can be accessed by visiting `http://localhost:5173` in
your browser.

!!! success
    Always make sure to [verify the code][verification] that you run.


### ...connecting to a remote JoinMarket NG instance

Do all the same steps as in [Connecting to a local JoinMarket NG instance](#connecting-to-a-local-joinmarket-ng-instance)
but before starting Jam (either directly or with docker), create a ssh tunnel
to the remote host.

```sh
ssh yourhost.local -v -N \
  -L 28183:127.0.0.1:28183 -L 8000:127.0.0.1:8000
```

---

Once you managed to install Jam, make sure to understand how to use it.

[:octicons-arrow-right-24: First Use][cheatsheet]

### ... Configure to run `jmwalletd`, `jm-orderbook-watcher` and `jam` services at start up (optional but recommended)
The following will setup three services that run at startup, so you don't need to manually start Jam or any related daemon. That is, every time you boot your server, you can access Jam via the URL you have configured (e.g. `http://localhost:5173`) without any further action.

The service scripts below assume a standard JoinMarket NG installation, such as:  
Working/data directory: `/home/joinmarket/.joinmarket-ng`  
Virtual environment: `/home/joinmarket/.joinmarket-ng/venv`  
Jam source directory: `/home/joinmarket/jam`  
User and group: `joinmarket` and `joinmarket`  

#### Create these files with the content below each
For the `jmwalletd.service`, create this file:
```sh
sudo nano /etc/systemd/system/jmwalletd.service
```
...and add this content
```sh
[Unit]
Description=JoinMarket NG Wallet Daemon For Jam
After=network.target

[Service]
User=joinmarket
Group=joinmarket
WorkingDirectory=/home/joinmarket/.joinmarket-ng
ExecStart=/home/joinmarket/.joinmarket-ng/venv/bin/jmwalletd
Restart=always
RestartSec=10s
PrivateDevices=yes
ProtectSystem=full
NoNewPrivileges=yes

[Install]
WantedBy=multi-user.target
```
For the `jm-orderbook-watcher.service`, create this file:
```sh
sudo nano /etc/systemd/system/jm-orderbook-watcher.service
```
...and add this content
```sh
[Unit]
Description=JoinMarket NG Orderbook Watcher For Jam
After=network.target

[Service]
User=joinmarket
Group=joinmarket
WorkingDirectory=/home/joinmarket/.joinmarket-ng
ExecStart=/home/joinmarket/.joinmarket-ng/venv/bin/jm-orderbook-watcher
Restart=always
PrivateDevices=yes
ProtectSystem=full
NoNewPrivileges=yes

[Install]
WantedBy=multi-user.target
```
For the `jam.service`, create this file:
```sh
sudo nano /etc/systemd/system/jam.service
```
...and add this content
```sh
[Unit]
Description=Jam service
After=network.target

[Service]
User=joinmarket
Group=joinmarket
WorkingDirectory=/home/joinmarket/jam
Environment=JAM_BACKEND=joinmarket-ng
ExecStart=/usr/bin/npx vite
Restart=always
PrivateDevices=yes
ProtectSystem=full
NoNewPrivileges=yes

[Install]
WantedBy=multi-user.target
```
#### Reload for applying new config, enable services at boot and start them

The following command will reload the new configuration files so they are recognized by `systemd`:
```sh
sudo systemctl daemon-reload
```
The following will enable the services to be run at startup:
```sh
sudo systemctl enable jmwalletd
sudo systemctl enable jm-orderbook-watcher
sudo systemctl enable jam
```
Finally, these commands will start the services:
```sh
sudo systemctl start jmwalletd
sudo systemctl start jm-orderbook-watcher
sudo systemctl start jam
```

#### Verify that the services are starting at boot
These commands will tell you which of your services is set to start at boot:
```sh
systemctl is-enabled jmwalletd.service
systemctl is-enabled jm-orderbook-watcher.service
systemctl is-enabled jam.service
```

#### Tail the logs of the services
It can be helpful as well to get the logs in realtime for each of the services. These commands will achieve that:
```sh
sudo journalctl --follow --unit jmwalletd.service --output cat --priority=debug
sudo journalctl --follow --unit jm-orderbook-watcher.service --output cat --priority=debug
sudo journalctl --follow --unit jam.service --output cat --priority=debug
```

[cheatsheet]: ../interface/00-cheatsheet.md
