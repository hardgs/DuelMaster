// GENERATED from 58809685.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(58809685, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon 1 \"Elfnote Seraphim Token\" (Plant/Tuner/FIRE/ATK 0/DEF 0) with the declared Level.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "both",
          where: "deck",
          filter: {
            where: "field",
            who: "both",
            kind: "any",
            attribute: "FIRE",
            names: ["elfnote seraphim token"],
            atk: 0,
            typeInc: "Tuner",
            isToken: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Elfnotes: Quatrain of Succession" });
