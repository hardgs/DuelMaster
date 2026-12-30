// GENERATED from 44654994.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(44654994, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "and if you do, negate the activation, and if you do that, destroy that monster, then if you have 3 or more different Monster Types on your field, you can return all Spells/Traps your opponent controls to the hand.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "control",
          who: "me",
          filter: {
            where: "field",
            who: "both",
            kind: "monster",
            names: ["artmage"],
          },
          n: {
            min: 1,
            max: 1,
          },
        }, {
          t: "chain",
          who: "opponent",
          kind: "monster",
        }],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Artmage Impasto -Recapture-" });
