// GENERATED from 9056100.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';

export default defineCard(9056100, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    description: "During your Main Phase, you can Normal Summon 1 \"Ice Barrier\" monster in addition to your Normal Summon or Set.",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0);
    },
    operation: (g) => {
    },
  });
}, { name: "General Grunard of the Ice Barrier" });
