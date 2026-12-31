// GENERATED from 68366996.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(68366996, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_started",
    description: "If this card battles, after damage calculation, you can Special Summon 1 Level 4 or lower Gemini monster from your Deck, except \"Gemini Soldier\".",
    condition: (g) => {
      return ((g.event.attacker != null) && (g.event.attacker.uid === g.card.uid));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            kind: "monster",
            levelMax: 4,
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
}, { name: "Gemini Soldier" });
