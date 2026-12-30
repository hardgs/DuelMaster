// GENERATED from 35261759.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(35261759, (c) => {
  c.activate({
    description: "Banish 10 cards from the top of your Deck, face-down; draw 2 cards.",
    condition: (g) => {
      return ((g.deckCount(g.player) >= 10) && g.canDraw(g.player, 2));
    },
    operation: (g) => {
      g.banish(g.deckTop(g.player, 10), {
        faceDown: true,
      });
      g.draw(g.player, 2);
    },
  });
}, { name: "Pot of Desires" });
