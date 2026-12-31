// GENERATED from 43034264.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';

export default defineCard(43034264, (c) => {
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    description: "During your Main Phase, you can Normal Summon 1 \"Qli\" monster in addition to your Normal Summon/Set. (You can only gain this effect once per turn.) Normal Summons of \"Qli\" monsters cannot be negated.",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0);
    },
    operation: (g) => {
    },
  });
}, { name: "Laser Qlip" });
