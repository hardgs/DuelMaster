// GENERATED from 51435705.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(51435705, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If you control a face-up \"Chronomaly\" monster: You can discard this card to the Graveyard; add 1 \"Chronomaly\" monster from your Deck or Graveyard to your hand, except \"Chronomaly Crystal Skull\".",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discardSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "grave"],
          filter: {
            names: ["chronomaly"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Chronomaly Crystal Skull" });
