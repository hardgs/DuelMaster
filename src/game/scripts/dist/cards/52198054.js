// GENERATED from 52198054.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(52198054, (c) => {
  c.activate({
    range: ["grave"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "This card's name becomes \"Tri-Blaze Accelerator\" while in the Spell & Trap Zone. During either player's Main Phase: You can send 1 \"Volcanic\" card from your hand to the Graveyard, and if you do, draw 1 card. During either player's Main Phase: You can banish this card from your Graveyard; send 1 \"Vol",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendFrom",
        from: "hand",
        n: 1,
        filter: {
          names: ["volcanic"],
        },
      }) === false)) {
        return false;
      }
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: {
            names: ["volcanic"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Blaze Accelerator Reload" });
