// GENERATED from 12612470.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';

export default defineCard(12612470, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    description: "During your Main Phase: You can move this card to an unused adjacent Main Monster Zone.",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0);
    },
    operation: (g) => {
    },
  });
}, { name: "Procession of the Tea Jar" });
