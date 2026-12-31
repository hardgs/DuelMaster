// GENERATED from 67934141.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op, kit_pay } from '../kit.js';

export default defineCard(67934141, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 1000 ATK for each face-up FIRE monster on the field, except this card.",
    stat: {
      atk: (g, t) => {
        return (1000 * len(kit_candidates({
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            attribute: "FIRE",
            kind: "monster",
            faceUp: true,
          },
        }, g)));
      },
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can send 1 other face-up FIRE monster you control to the Graveyard; inflict 500 damage to your opponent.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendFrom",
        from: "field",
        n: 1,
        filter: {
          attribute: "FIRE",
          kind: "monster",
          faceUp: true,
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Ultimate Baseball Kid" });
