// GENERATED from 67169062.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(67169062, (c) => {
  c.activate({
    description: "Target 5 monsters in your GY; shuffle them into the Deck, then draw 2 cards.",
    condition: (g) => {
      return ((len(g.grave(g.player).filter((h) => {
        return h.isMonster();
      })) >= 5) && g.canDraw(g.player, 2));
    },
    operation: async (g) => {
      let pool = g.grave(g.player).filter((h) => {
        return h.isMonster();
      });
      let ts = await g.selectCards({
        from: pool,
        min: 5,
        max: 5,
        title: "Choose 5 monsters to shuffle into the Deck",
      });
      if ((len(ts) < 5)) {
        return;
      }
      g.toDeck(ts, {
        position: "shuffle",
      });
      g.draw(g.player, 2);
    },
  });
}, { name: "Pot of Avarice" });
