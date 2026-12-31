// GENERATED from 69757518.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(69757518, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 1000 ATK for each Xyz Material attached to it.",
    stat: {
      atk: (g, t) => {
        return (1000 * len(kit_candidates({
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            isXyz: true,
          },
        }, g)));
      },
    },
  });
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "battle_end",
    description: "At the end of the Battle Phase: You can pay half your Life Points, then target 2 cards in any Graveyard(s); place 1 of them on the top of the Deck, and if you do, attach the other to this card as an Xyz Material.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "payLpHalf",
      }) === false)) {
        return false;
      }
      return true;
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "both",
        filter: [],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "top",
      });
    },
  });
}, { name: "Number C5: Chaos Chimera Dragon" });
