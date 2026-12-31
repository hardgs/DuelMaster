// GENERATED from 35638627.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(35638627, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "This card cannot be Special Summoned. Negate the effects of Effect Monsters destroyed by battle with this card. If this card destroys an opponent's monster by battle, it can attack once again in a row.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        prop: "negated_effects",
        dur: "permanent",
      });
    },
  });
}, { name: "Worm Warlord" });
