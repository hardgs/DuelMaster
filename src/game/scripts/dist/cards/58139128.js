// GENERATED from 58139128.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(58139128, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Gains 200 DEF for each \"Gravekeeper's\" monster in your GY. Negate all monster effects that activate in the GY, except \"Gravekeeper's\" monsters. While \"Necrovalley\" is on the field, your opponent cannot activate Field Spell Cards, also Field Spell Cards cannot be destroyed by your opponent's card eff",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        dur: "end_turn",
        def: 200,
      });
    },
  });
}, { name: "Gravekeeper's Shaman" });
