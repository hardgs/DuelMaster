// GENERATED from 25857246.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(25857246, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "You can Ritual Summon this card with any \"Nekroz\" Ritual Spell. Must be Ritual Summoned, without using any Level 8 monsters. You can only use each of these effects of \"Nekroz of Valkyrus\" once per turn.\n● When an opponent's monster declares an attack: You can banish 1 \"Nekroz\" card from your GY and ",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            names: ["nekroz"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "negateAttack",
      });
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "me",
          where: "hand",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 2,
          },
        },
      });
    },
  });
}, { name: "Nekroz of Valkyrus" });
