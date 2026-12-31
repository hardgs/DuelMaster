// GENERATED from 70791313.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(70791313, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Each time a Spell Card is activated, place 1 Spell Counter on this card when that Spell resolves (max. 3).",
    operation: async (g) => {
      await kit_op(g, {
        op: "counter",
        mode: "add",
        kind: "Spell",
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
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can remove 3 Spell Counters from this card; draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Royal Magical Library" });
