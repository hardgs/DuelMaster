// GENERATED from 46130346.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(46130346, (c) => {
  c.activate({
    description: "Inflict 500 damage to your opponent.",
    operation: (g) => {
      g.damage(g.opponent, 500);
    },
  });
}, { name: "Hinotama" });
