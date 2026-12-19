# Earn

Use the 'Earn' tab to earn [sats][sats] by offering liquidity to other market
participants. You will be acting as a [market maker][maker]. Creating a
[fidelity bond][bond] is recommended.
In Jam, takers pay 100% of the mining fees: as a market maker, you will not pay anything. Just profit!

[sats]: ../glossary.md#sats
[bond]: ../glossary.md#fidelity-bond

![](../assets/interface/earn.png#only-dark)

![](../assets/interface/earn-light.png#only-light)

## Offer

Choose the type of your offer:

1. **Free offer:** you charge no fee.
2. **Absolute offer:** the fee you are charging is set in absolute terms, e.g. as `500 sats`.
3. **Relative offer:** the fee you are charging is set in percentage terms, e.g. as `0.01%`.

For an absolute or relative offer, pick one of the fee values shown below the
offer type. You need a [fidelity bond][fb] to charge a fee: without one, only a
free offer can be started.

To enter your own fee instead, enable 'Expert Features' and 'Custom Earn Fee
Values' in the [Settings][settings]. Be careful, as custom fee values can have
a negative impact on your privacy.

Open the _Earn options_ dropdown to set the 'Minimum amount': you will not take
part in collaborative transactions below this amount. It defaults to 100,000
sats and must be at least 27,300 sats.

Click 'Start' to publish your offer. Low fees increase your chances of being
chosen, but there is no guarantee that your offer is taken, and it can take
some time.

## While earning

While the service runs, Jam shows your current offer: its ID, the fee, and the
minimum and maximum size. The maximum size depends on the funds in your jars.
Jam also checks whether the offer shows up in your local [orderbook][orderbook]
('Visible in local orderbook'). Once your fidelity bond shows up in the local
orderbook too, Jam also shows its bond value.

![](../assets/interface/earn-running.png#only-dark)

![](../assets/interface/earn-running-light.png#only-light)

Click 'Stop' to take your offer off the market.

## Earnings report

Click 'Show earnings report' to see what you have earned: the totals for all
time, the last 90 days, 30 days and 24 hours, a chart of the daily earnings,
and a list of the collaborative transactions you took part in as a maker. You
can search the list and download it as a CSV file.

## Fidelity Bonds

Make sure to [create a fidelity bond][fb] to increase the chances of your offer
being taken.

A fidelity bond is a mechanism which ensures that market actors act honestly. It
is a protection mechanism against [Sybil attacks][sybil]. A fidelity bond makes
the creation of cryptographic identities costly.

Fidelity bonds improve the privacy guarantees of the whole system and increase
your chance of being chosen as a [market maker][maker] drastically.

Be aware that funds locked in a Fidelity Bond will **not** be included in your offer amount,
so remember to keep additional funds in order to participate as a market maker.

!!! warning
    It is impossible to move or spend funds that are locked in a fidelity bond
    before the bond expires. They **cannot be used in collaborative transactions 
    (neither as [taker][taker] nor as [maker][maker])**
    as fidelity bonds are time-locked by the Bitcoin protocol.

[:octicons-arrow-right-24: Fidelity Bonds][fb]

## Things to note

- The funds you offer need at least 1 confirmation. Until then, Jam shows that
  the earn preconditions are not fulfilled.
- If your wallet contains a fidelity bond that is not frozen, freeze it first.
- You cannot start earning while a collaborative transaction runs.

Once you are done earning, you can sweep all funds to an external wallet.

[:octicons-arrow-right-24: Sweep][sweep]

[fb]: fidelity-bonds.md
[sybil]: ../glossary.md#sybil-attack
[taker]: ../glossary.md#taker
[maker]: ../glossary.md#maker
[settings]: settings.md
[orderbook]: ../market/orderbook.md
[sweep]: 04-sweep.md
