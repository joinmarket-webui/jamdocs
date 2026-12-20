# Fees

Fees play a crucial role in the incentive structure of both Bitcoin and
JoinMarket. They form the basis for the economic incentives of both systems. In
Bitcoin, you pay fees to a miner in order for your transaction to be included in
a block. The higher the fee you are willing to pay, the higher the likelihood
that your transaction will be included quickly.

In JoinMarket, you pay fees to [market makers][maker] in order to use their
liquidity. Both of you benefit from the collaborative transaction, but only you
pay: the market maker earns the fee for waiting around and providing the
liquidity.

Consequently, when you are sending a collaborative transaction in Jam—or when you are using the scheduler to do multiple transactions—you have to pay fees to miners and makers. How high these fees are depends on market and [mempool][mempool] conditions.

Of course, you can offer liquidity yourself via the [Earn][earn] functionality, allowing you to be on the receiving end when it comes to maker fees.

[:octicons-arrow-right-24: Earn][earn]

[maker]: ../glossary.md#maker
[mempool]: ../glossary.md#mempool
[earn]: ../interface/03-earn.md

## Paying Maker Fees

When doing a collaborative transaction via the [Send][send] or [Sweep][sweep] tabs,
you are taking liquidity offers from others, effectively becoming a [market
taker][taker].

How much you will pay in maker fees depends on the fee market of the current offers. You can get an overview of fees by inspecting the order book.

[:octicons-arrow-right-24: FAQ: How high are the fees that I do have to pay?][faq-fees]

[:octicons-arrow-right-24: Orderbook][orderbook]

[orderbook]: orderbook.md

[sweep]: ../interface/04-sweep.md
[send]: ../interface/02-send.md
[taker]: ../glossary.md#taker

## Paying Mining Fees

Just like all users of [onchain][onchain] bitcoin, you will have to pay
transaction fees to miners.

[onchain]: ../glossary.md#onchain

Note that collaborative transactions are larger, in terms of bytes, than
"regular" bitcoin transactions. Since the cost of an onchain transaction is
determined by its size in bytes—not by value transferred—a collaborative
transaction is more expensive than a [simple spend][ss].


[:octicons-arrow-right-24: FAQ: How high are the fees that I do have to pay?][faq-fees]

[:octicons-arrow-right-24: Mempool][mempool]

[mempool]: mempool.md
[ss]: ../privacy/01-fundamentals.md#bitcoin-transaction-types
[faq-fees]: ../FAQ.md#how-high-are-the-fees-that-i-do-have-to-pay

## Earning Maker Fees

As mentioned above, you can use the [Earn][earn] tab to earn maker fees
yourself. Simply choose an offer type, select how many fees you would like to earn, and press "Start".

Make sure to check the [orderbook][orderbook] to compare your offer with current
market rates. If your offer isn't competitive, it's likely nobody will take it and thus
you will earn zero sats.

[orderbook]: orderbook.md

[:octicons-arrow-right-24: FAQ: How much can I earn?][faq-earn]

[:octicons-arrow-right-24: Orderbook][orderbook]

[faq-earn]: ../FAQ.md#how-much-can-i-earn

## Fee Conversion

All fees are denominated in [sats][sats]. Use one of the tools below to convert them to fiat:

- [Sats converter](https://bitcoiner.guide/convert/)
- [mempool.space converter](https://mempool.space/tools/calculator)

[sats]: ../glossary.md#sats

---

See also "fees and safety" from the JoinMarket NG documentation.

[:octicons-arrow-right-24: Fees and Safety][fee-note]

[fee-note]: https://github.com/joinmarket-ng/joinmarket-ng/blob/main/docs/README-tumbler.md#fees-and-safety
