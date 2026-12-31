// GENERATED from 99150062.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(99150062, (c) => {
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "special_summoned",
    description: "When your opponent Special Summons a monster(s), you can Special Summon 1 Level 3 or lower \"Naturia\" monster from your Deck.",
    condition: (g) => {
      return ((g.event.player !== g.player) && ((g.event.card != null) && (g.event.card.level <= 3)));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["naturia"],
            kind: "monster",
            levelMax: 3,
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
}, { name: "Naturia Antjaw" });
