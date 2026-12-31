// GENERATED from 92001300.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(92001300, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "All \"Ancient Gear\" monsters gain 300 ATK. Each time a monster is Normal Summoned/Set, place 1 counter on this card. If you Tribute Summon an \"Ancient Gear\" monster face-up, you can Tribute this card instead, if the number of its counters is equal to or greater than the number of required Tribute(s).",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            names: ["ancient gear"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 300,
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "counter",
        mode: "add",
        kind: "counter",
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
        op: "tribute",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            names: ["ancient gear"],
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Ancient Gear Castle" });
