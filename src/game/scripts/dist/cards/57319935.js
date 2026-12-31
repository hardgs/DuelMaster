// GENERATED from 57319935.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_pay } from '../kit.js';

export default defineCard(57319935, (c) => {
  c.trigger({
    range: ["grave"],
    speed: 2,
    event: "battle_destroyed",
    mandatory: true,
    description: "When an Xyz Monster you control is destroyed by battle: Pay 1000 Life Points; you reveal 1 Xyz Monster from the Extra Deck with a Rank less than or equal to that destroyed monster's, and so can your opponent (simultaneously). The player who revealed the monster with lower ATK takes damage equal to t",
    condition: (g) => {
      return (((g.event.card != null) && (g.event.card.owner === g.player)) && kit_matches({
        kind: "monster",
        isXyz: true,
      }, g.event.card, g));
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "payLp",
        n: 1000,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damagePer",
        who: "opponent",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        stat: "atk",
        mult: 1,
      });
    },
  });
}, { name: "Xyz Xtreme !!" });
