// GENERATED from 89928517.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89928517, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can make both players show 1 card from their hands, and if both the shown cards are the same type of card, apply 1 of these effects, depending on the type.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Monster: Each player can Special Summon their monster.", "Spell: Each player draws 2 cards.", "Trap: Each player sends exactly 2 cards from their Deck to their GY."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "attack",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "draw",
          n: 2,
          who: "both",
        });
      }
    },
  });
}, { name: "Two-for-One Team" });
