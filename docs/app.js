// A copy of the steps in lib/screens/reward_screen.dart, for this page.
"use strict";

const BRANDS = ["Amazon", "Starbucks", "Nike", "Apple", "Target"];
const BILLS = [
  { type: "Visa", number: "4532", amount: "$120.50", date: "Aug 20, 2025", status: "Paid" },
  { type: "Mastercard", number: "8765", amount: "$75.00", date: "Aug 15, 2025", status: "Pending" },
  { type: "American Express", number: "1098", amount: "$200.30", date: "Aug 10, 2025", status: "Paid" },
];

const $ = (id) => document.getElementById(id);
let redeemedAt = null;
let page = 0;

function showReward() {
  $("reward").textContent = redeemedAt ? `Reward used at ${redeemedAt}` : "You've unlocked a $10 reward!";
  $("redeem").textContent = redeemedAt ? "Redeemed" : "Redeem now";
  $("redeem").disabled = Boolean(redeemedAt);
}

function line(className, text) {
  const element = document.createElement("p");
  element.className = className;
  element.textContent = text;
  return element;
}

function showBill() {
  const bill = BILLS[page];
  $("card").replaceChildren(
    line("type", bill.type),
    line(`status ${bill.status.toLowerCase()}`, bill.status),
    line("number", `•••• ${bill.number}`),
    line("amount", bill.amount),
    line("due", `Due ${bill.date}`),
  );
  $("position").textContent = `${page + 1} of ${BILLS.length}`;
  $("previous").disabled = page === 0;
  $("next").disabled = page === BILLS.length - 1;
}

for (const name of [...BRANDS, ""]) {
  const button = document.createElement("button");
  button.value = name;
  button.textContent = name || "Close without choosing";
  if (!name) button.className = "plain";
  $("shop-list").append(button);
}

$("redeem").addEventListener("click", () => {
  $("shops").returnValue = "";
  $("shops").showModal();
});
$("shops").addEventListener("close", () => {
  if (!$("shops").returnValue) return;
  redeemedAt = $("shops").returnValue;
  $("message").textContent = `Your $10 reward was used at ${redeemedAt}.`;
  showReward();
});
$("bell").addEventListener("click", () => {
  $("message").textContent = redeemedAt
    ? `You used your $10 reward at ${redeemedAt}.`
    : "You have a $10 reward to redeem.";
});
$("previous").addEventListener("click", () => { page -= 1; showBill(); });
$("next").addEventListener("click", () => { page += 1; showBill(); });
$("reset").addEventListener("click", () => {
  redeemedAt = null;
  page = 0;
  $("message").textContent = "";
  showReward();
  showBill();
});

showReward();
showBill();
