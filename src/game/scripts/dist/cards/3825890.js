// GENERATED from 3825890.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op } from '../kit.js';

export default defineCard(3825890, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Tribute Summon this card by Tributing 1 \"Gravekeeper's\" monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            names: ["gravekeeper's"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "This card gains 200 ATK for each \"Gravekeeper's\" monster in your Graveyard.",
    stat: {
      atk: (g, t) => {
        return (200 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            names: ["gravekeeper's"],
            kind: "monster",
          },
        }, g)));
      },
    },
  });
}, { name: "Gravekeeper's Visionary" });
