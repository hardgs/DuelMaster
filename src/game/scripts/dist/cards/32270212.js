// GENERATED from 32270212.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(32270212, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you control \"Shining Sarcophagus\" and a monster that mentions it: Special Summon up to 2 Level 4 or lower monsters with different names that mention \"Shining Sarcophagus\" from your hand and/or Deck, also, for the rest of this turn after this card resolves, you cannot Special Summon from the Extra",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "hand"],
          filter: {
            names: ["shining sarcophagus"],
            kind: "monster",
            levelMax: 4,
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
}, { name: "Ties That Bind" });
