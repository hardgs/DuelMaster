// GENERATED from 74875003.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(74875003, (c) => {
  c.trigger({
    range: ["monster", "hand"],
    speed: 1,
    event: "summoned",
    description: "When this card is Summoned: You can Special Summon up to 2 \"Ra's Disciple\" from your hand and/or Deck.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "hand"],
          filter: {
            names: ["ra's disciple"],
            kind: "monster",
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Ra's Disciple" });
