// GENERATED from 84341431.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(84341431, (c) => {
  c.trigger({
    range: ["grave", "hand"],
    speed: 1,
    event: "destroyed",
    description: "If this card is destroyed by a card effect and sent to the Graveyard: You can Special Summon 1 \"Archfiend\" monster from your hand.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["archfiend"],
            kind: "monster",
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
}, { name: "Archfiend Giant" });
