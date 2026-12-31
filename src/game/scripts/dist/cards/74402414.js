// GENERATED from 74402414.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(74402414, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Activate this card by sending your entire hand to the GY; banish 5 Spells/Traps from your Deck. Each time your opponent activates a Spell Card, place 1 Chronicle Counter on this card when that Spell Card resolves. You can remove 2 Chronicle Counters from this card; your opponent chooses 1 card banis",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: {
            kind: "spelltrap",
          },
          n: {
            min: 5,
            max: 5,
          },
        },
      });
      await kit_op(g, {
        op: "counter",
        mode: "add",
        kind: "Chronicle",
        n: 1,
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "counter",
        mode: "remove",
        kind: "Chronicle",
        n: 2,
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If this face-up card in the Spell & Trap Zone leaves the field: You take 500 damage for each card currently banished by this card's effect.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "me",
      });
    },
  });
}, { name: "Spell Chronicle" });
