// GENERATED from 49238328.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, aconcat, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(49238328, (c) => {
  c.activate({
    description: "Banish 6 random face-down cards from your Extra Deck; draw 2 cards.",
    condition: (g) => {
      return ((len(g.extraDeck(g.player)) >= 6) && g.canDraw(g.player, 2));
    },
    operation: (g) => {
      let ex = aconcat(g.extraDeck(g.player));
      let take = [];
      let i = 0;
      while (T(truthy(((i < 6) && len(ex))))) {
        take.push(ex.splice(g.random(len(ex)), 1)[0]);
        i = (i + 1);
      }
      g.banish(take, {
        faceDown: true,
      });
      g.draw(g.player, Math.floor(2));
    },
  });
}, { name: "Pot of Extravagance" });
