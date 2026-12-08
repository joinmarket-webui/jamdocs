# FAQ

Have a question that is not listed here? [Let us know!][contribute]

[:octicons-arrow-right-24: Contributing][contribute]

[contribute]: contribute.md

## Frequently Asked Questions

This FAQ compiles questions that relate to Jam in particular. For things related
to JoinMarket in general, please refer to the [JoinMarket documentation][jm-docs].

[jm-docs]: https://github.com/joinmarket-ng/joinmarket-ng/blob/main/docs/index.md

### How much can I earn?

Earning sats entails providing liquidity to other market participants.
Consequently, how much you can earn depends on multiple factors, market
conditions and liquidity size being two of them. In general, the more liquidity
you provide, the more you can earn. That being said, you are competing in an
open market, and because competition is global and only constraint by market
forces, the margin is usually thin.

If your offers are not taken by market participants, your offer might be too
expensive. Check the [order book][orderbook] and compare your offer to the
market price. If your offer is competitive and is still ignored, make sure to
create a [Fidelity Bond][glossary], which signals that you are a serious market
participant and not a malicious entity.

See also "[Set your fees][jm-maker-fees]" from the JoinMarket NG
documentation.

[jm-maker-fees]: https://github.com/joinmarket-ng/joinmarket-ng/blob/main/docs/README-maker.md#set-your-fees

### How high are the fees that I do have to pay?

The amount of [fees][fees] you have to pay depends on market and blockspace
conditions. They are dictated by supply and demand, both for collaborative
transactions and single user transactions.

Market [makers][glossary] provide liquidity and set the fee they want to earn,
either in absolute or percentage terms. Market [takers][glossary] have to agree
to take these offers voluntarily. Check the [orderbook][orderbook] to get an
up-to-date overview of the current fee market.

In addition to these fees, you will have to pay mining fees for you and the makers. Mining fees depend
on how many transactions are currently in the [mempool][glossary]. Inspect your
mempool or use a public site like [mempool.space][ms] to do a fee estimation.

!!! hint

    It is recommended that you [run your own mempool.space
    instance][ms-install] on your full node.

See also "[Fees and safety][fee-note]" from the JoinMarket documentation.

[fee-note]: https://github.com/joinmarket-ng/joinmarket-ng/blob/main/docs/README-tumbler.md#fees-and-safety
[fees]: market/fees.md
[orderbook]: market/orderbook.md
[glossary]: glossary.md
[ms]: https://mempool.space/
[ms-install]: https://github.com/mempool/mempool#one-click-installation

### What is the password used for?

The password is used for encrypting the wallet file. 
It is **not** used as a passphrase that extends your mnemonic seed (also known as the 13th or 25th word).
Only the mnemonic seed is needed to recover your funds, e.g. when you restore your wallet on a different device.

### Does Jam support PayJoin?

No, currently Jam doesn't support PayJoin, both for sending and receiving.
PayJoin support is on the roadmap.

### I'm getting an error when trying to open the wallet

The following error means that JoinMarket NG could not open the wallet file:

```
Wallet cannot be created/opened, it is locked.
```

!!! warning
    Make sure that you have **written down your wallet seed** before executing
    *any* command

Please make sure that:

- No other process is using the wallet, e.g. a second instance of `jmwalletd`
  or a second docker container using the same data volume.
- The wallet file is readable and writable by the user running `jmwalletd`.

[Check the logs](#how-do-i-view-the-log-file) for details.

### Why is my collaborative transaction taking so long?

This can have multiple reasons. Tor or general network connection issues,
participants not responding in a timely manner, no coin eligible to source
commitments ([see the docs][sourcing-commitments]), period of slow
block production, unexpected increase of transaction fees, etc.

[sourcing-commitments]: https://github.com/joinmarket-ng/joinmarket-ng/blob/main/docs/troubleshooting.md#insufficient-funds-or-no-eligible-podle-utxo

For a better assessment, the following can be taken as a guideline:

- single collaborative transactions generally take only a few minutes (<15min)
- a scheduled sweep can take hours, even days (<3days)

If an operation takes longer than that, then there might be a different issue.
See ["Something else is/seems stuck"](#something-else-isseems-stuck-what-can-i-do) for more info.

### Does Jam need to be open for/during coinjoin?

To participate in coinjoin(s) the wallet needs to be active (unlocked).
This does not require Jam to be open, as the unlocked wallet stays active after closing the browser.

The rest of your setup needs to keep running and be online.

This applies to both as a [_taker_](/glossary/#taker) (Send/Sweep) and as a [_maker_](/glossary/#maker) (Earn).

### Something else is/seems stuck; what can I do?

If a single collaborative transaction takes hours, or if your
scheduled sweep already takes over three days, there might be a different
underlying problem.

A general rule of thumb is: Any operation either succeeds or fails. 
If an operation is aborted prematurely, there is no danger of loss of funds.

All operations can be aborted by **locking your wallet**.

Since Jam does not yet have a way to provide fine grained error information to users,
it is always a good idea to inspect the log files for warning and error messages.

### How do I view the log file?

You can view the logs of the wallet daemon inside the app
(See Settings > Show logs). This requires an unlocked wallet.

If you run the `standalone-ng` docker image yourself, you can find all log
files inside the container in directory `/var/log/jam-ng/`, with one
subdirectory per service: `jmwalletd`, `obwatcher` and `tor`. See the
`jmwalletd` logs for problems with Jam.

e.g. `tail -n 200 -f /var/log/jam-ng/jmwalletd/current`

If you run JoinMarket NG natively as a system service, use `journalctl`
(see [installation](/software/installation/#tail-the-logs-of-the-services)).

e.g. `sudo journalctl -fu jmwalletd.service`

To get more detailed logs, increase the log level as described in the
JoinMarket NG [logging configuration][jm-logging].

[jm-logging]: https://github.com/joinmarket-ng/joinmarket-ng/blob/main/docs/technical/configuration.md#logging

### How to resolve "No connection to gateway"?

This can have several reasons and basically means that the UI cannot reach the backend service.
Depending on your [installation](/software/installation/) (native setup, docker images,
local/remote hosts, etc.), there are a number of things you should verify.

Please make sure that:

- Your Bitcoin Core instance is up and running, fully synced and is accepting RPC requests.

```
bitcoin-cli getblockchaininfo
```

- The backend service is running and is reachable on the specified ports.
  Verify that you get a response from the server, by executing a request
  _on the host that is running your JoinMarket instance_ (if you run an Umbrel node, 
  this requests needs to be executed _inside_ the Jam docker container):

```
curl --insecure https://127.0.0.1:28183/api/v1/session
```

- [Check the logs](#how-do-i-view-the-log-file) for any errors or warnings.

- If all the above fails, try restarting every service or do a complete node reboot.

- As a last resort, seek help in the [support channel](/contribute/#say-hello).

### Why is my offer not shown in the orderbook?

It takes some time for your node to retrieve individual offers in the orderbook.
Similar to mempools, depending on your directory nodes and message channels, 
not everyone sees the same offers and there is no "The Orderbook".
Wait a couple of time and refresh your local orderbook. 
If you can't see your own offer after a few minutes, only then there may be a problem.

### Can I import an existing wallet?

Yes, an existing wallet can be imported via the web interface using the button
labeled "Import existing wallet" on the starting page. Enter the wallet's
recovery phrase (seed) and, if it has one, its BIP39 passphrase.

### Can I use my wallet from the old JoinMarket backend?

Not the wallet file. Jam uses JoinMarket NG as its backend, and the
`wallet.jmdat` file of the old backend (joinmarket-clientserver) uses a
different, incompatible format. Do not copy or rename it to make it appear
compatible.

Instead, [import the wallet](#can-i-import-an-existing-wallet) with its
recovery phrase (seed) and its BIP39 passphrase (called "mnemonic extension" in
the old backend), if it has one.

!!! warning
    Stop the old backend before importing. Do not operate the old and the
    imported wallet at the same time.

The seed does not restore labels, frozen coins or the history of your previous
collaborative transactions. After importing, compare addresses and the balances
of all jars with the old wallet. Keep the backup of your old wallet. See the
JoinMarket NG guide on [recovery and migration][jm-recover] for details,
including how to recover fidelity bonds.

[jm-recover]: https://github.com/joinmarket-ng/joinmarket-ng/blob/main/docs/recover-wallet.md

### How can I delete/remove a wallet?

It is not possible to remove a wallet in the GUI.

A wallet can be removed by manually deleting the wallet file in the `wallets`
directory of JoinMarket NG's data directory:

- native installation: `~/.joinmarket-ng/wallets/` of the user running `jmwalletd`
- `standalone-ng` docker image: `/root/.joinmarket-ng/wallets/` inside the
  container (stored in the mounted data volume, e.g. `jmdatadir`)

!!! warning
    Don't do this without having your backup.
    You may lose all your money, as there is no way to undo the deletion.

### Which bitcoin address types are supported?

For sending, all address types are supported.
For receiving, only bech32 (p2wpkh) addresses are used.

### How can I speed up/bump an unconfirmed transaction?

Bumping an unconfirmed transaction currently has to be done manually and can only be done by using CPFP.
This means that you need 1 or more outputs of the transaction to be able to bump it.

Bumping can be done with the following steps:

- Figure out which unconfirmed output(s) to use to create the child transaction
- Freeze all other coins in that jar
- Send a (non-collaborative) transaction from that jar with a high(er) fee rate

Which fee rate to use to get confirmed in the desired timeframe has to be calculated manually.

!!! warning
    Be aware of the privacy and/or additional cost trade-offs.

### Can I try Jam on Testnet/Regtest/Signet?

Yes, it is possible to use Jam on testing networks.
It is recommended to use Regtest or Signet.
How to do this depends on how you are running Jam, as Bitcoin Core and JoinMarket NG need to be configured to use the test network
(see the `network` setting in the `[network_config]` section of JoinMarket NG's `config.toml`).
After that, Jam will automatically "switch" too.

### How can I see the transaction history?

Transaction history is a preview feature. In a build with **Feature Preview**
available, go to **Settings → Feature Preview** and turn on **Transaction History**.
If the preview controls are unavailable, this feature cannot be enabled from Settings in that build.

On the main wallet page, select **Show transaction history** below the wallet action
buttons to open **Recent Activity**. Select **View All** to see transaction dates,
types, amounts, net fees, confirmations, and transaction IDs.

Select **Download** in the history controls to save a CSV of the wallet's full
available history, not just the rows currently shown. The button is disabled
while history is loading or if there are no transactions to export.

Keep in mind that the history of an [imported wallet](#can-i-use-my-wallet-from-the-old-joinmarket-backend)
only contains what can be found on-chain: labels and the records of previous
collaborative transactions are not restored from the seed.


### Which Bitcoin Core versions are supported?

When using Bitcoin Core as its backend, JoinMarket NG uses descriptor wallets
and requires Bitcoin Core `v24` or later, including `v30` and newer. Bitcoin
Core needs to have wallet support enabled (i.e. do not run it with
`disablewallet=1`). Alternatively, JoinMarket NG can use a Neutrino service
instead of Bitcoin Core.

Unlike the old JoinMarket backend, no legacy (BerkeleyDB) wallet is needed, so
the `deprecatedrpc=create_bdb` setting in `bitcoin.conf` is no longer required.

See the JoinMarket NG [backend setup][jm-setup] for details.

[jm-setup]: https://github.com/joinmarket-ng/joinmarket-ng/blob/main/docs/setup.md#configure-backend
