// GENERATED from 85087012.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(85087012, (c) => {
  c.ignition({
    description: "Send up to 3 cards from the top of your Deck to the GY; this card gains 500 ATK for each (end of turn).",
    condition: (g) => {
      return (g.deckCount(g.player) > 0);
    },
    limit: {
      count: 1,
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Send 1", "Send 2", "Send 3"]);
      let k = Math.min((opt + 1), g.deckCount(g.player));
      g.mill(g.player, k);
      g.modifyStat(g.card, {
        atk: (500 * k),
      }, {
        duration: "end_turn",
      });
    },
  });
}, { name: "Card Trooper" });
