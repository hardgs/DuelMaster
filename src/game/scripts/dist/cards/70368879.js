// GENERATED from 70368879.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(70368879, (c) => {
  c.activate({
    description: "Draw 1 card.",
    condition: (g) => {
      return g.canDraw(g.player, 1);
    },
    operation: (g) => {
      g.draw(g.player, 1);
    },
  });
}, { name: "Upstart Goblin" });
