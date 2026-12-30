// GENERATED from 84025439.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(84025439, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 3 \"Super Quantal Mech Beast\" Xyz Monsters with different names from your GY.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            where: "grave",
            who: "me",
            kind: "monster",
            names: ["super quantal mech beast"],
            isXyz: true,
          },
          n: {
            min: 3,
            max: 3,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Super Quantal Mech King Great Magnus" });
