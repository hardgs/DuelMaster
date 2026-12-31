// GENERATED from 93053159.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(93053159, (c) => {
  c.ignition({
    range: ["grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "if you control this Fusion Summoned card and have 6 or more Fusion Monsters in your GY with different names that mention \"Fallen of Albaz\" as material: You can send all cards in each player's Extra Deck to the GY.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "both",
          where: ["extra", "deck"],
          filter: [],
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Alba System Dogmatikalamity" });
