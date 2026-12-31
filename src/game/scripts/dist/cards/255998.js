// GENERATED from 255998.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';

export default defineCard(255998, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    description: "During your Main Phase 1, you can activate this card's effect.",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0);
    },
    operation: (g) => {
    },
  });
}, { name: "Rapid Warrior" });
