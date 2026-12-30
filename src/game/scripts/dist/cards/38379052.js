// GENERATED from 38379052.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(38379052, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "You can Special Summon this card as an Effect Monster (Warrior/LIGHT/Level 4/ATK 800/DEF 800) with the following effect (this card is also still a Trap), then if you have a banished \"Argostars\" monster",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "and",
        c: [{
          t: "selfOnField",
        }, {
          t: "chain",
          who: "opponent",
        }],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
  c.activate({
    description: "you can return 1 card on the field to the hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            where: "field",
            who: "both",
            kind: "any",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Argostars - Slayer Eteo" });
