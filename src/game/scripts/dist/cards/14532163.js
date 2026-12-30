// GENERATED from 14532163.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(14532163, (c) => {
  c.activate({
    description: "Destroy all Attack Position monsters your opponent controls.",
    operation: (g) => {
      g.destroy(g.monsters(g.opponentOf(g.player)).filter((h) => {
        return h.inAttackPosition();
      }));
    },
  });
}, { name: "Lightning Storm" });
