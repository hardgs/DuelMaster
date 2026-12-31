// GENERATED from 5309481.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(5309481, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Negate the effects of Effect Monsters destroyed by battle with Zombie-Type monsters you control.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            race: "Zombie",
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
}, { name: "Revived King Ha Des" });
