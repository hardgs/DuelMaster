// GENERATED from 11155484.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(11155484, (c) => {
  c.activate({
    range: ["grave"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When a Spell/Trap Card, or monster effect, is activated: Destroy 1 \"Crystal Beast\" card you control, and if you do, negate that activation, and if you do that, destroy that card. If a \"Crystal Beast\" card(s) is placed in your Spell & Trap Zone while this card is in your GY, even during the Damage St",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "placeSpell",
        sel: {
          t: "search",
          who: "me",
          where: ["hand", "deck", "grave"],
          filter: {
            names: ["crystal beast"],
            race: "Beast",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Crystal Miracle" });
