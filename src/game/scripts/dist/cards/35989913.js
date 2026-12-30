// GENERATED from 35989913.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(35989913, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can Special Summon 1 \"Number 39: Utopia\" from your GY, and if you do, it gains ATK equal to the total ATK of all LIGHT \"Utopia\" and \"Utopic\" Xyz Monsters in your GY.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "chain",
      });
    },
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
            attribute: "LIGHT",
            names: ["number 39: utopia"],
            isXyz: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Endless Bond" });
