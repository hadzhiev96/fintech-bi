# Fintech BI

A card-issuing payments business: card transactions at merchants, the fees and fraud losses they carry, and the revenue analytics built on top of them.

## Language

### Loading

**Load date**:
The single real calendar day whose **Transactions** one pipeline run adds to the warehouse. Each run owns exactly one load date; re-running it replaces that day's **Transactions** rather than adding to them.
_Avoid_: Batch, run date, today

**Cutover date**:
The first **Load date**. The **Initial history** ends the day before it, and every day from it onward is loaded one **Load date** at a time.
_Avoid_: Go-live, start date

**Initial history**:
The one-off generation of all dimensions and roughly two years of past **Transactions**, ending the day before the **Cutover date**. Daily runs extend it with new **Transactions** only; its customers, cards and merchants stay fixed.
_Avoid_: Seed (clashes with dbt seeds), full refresh, regeneration

### Cards

**Card status**:
The state a person deliberately sets on a card: active, frozen or cancelled. Expiry is never a status choice; it follows from the card's expiry date.
_Avoid_: Card state

**Expired card**:
A card whose expiry date has passed on a given **Load date**, whatever its **Card status**.

**Active card**:
A card, on a given date, that has been issued, is not an **Expired card**, and has **Card status** active. Only active cards can make **Transactions**.
_Avoid_: Live card, valid card
