#!/usr/bin/env node

import { readFileSync } from "node:fs";

const input = readFileSync(new URL("./data_1.txt", import.meta.url), "utf8");
const values = input.trim().split(/\s+/).map(Number);
const frequencies = new Map<number, number>();

for (const value of values) {
  frequencies.set(value, (frequencies.get(value) ?? 0) + 1);
}

const ranked = [...frequencies].sort((a, b) => b[1] - a[1]);
const product = (entries: [number, number][]) =>
  entries.map(([value]) => value).reduce((result, value) => result * value);

console.log(product(ranked.slice(0, 3)));
console.log(product(ranked.slice(-3)));
