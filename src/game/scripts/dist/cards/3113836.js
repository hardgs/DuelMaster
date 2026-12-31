// GENERATED from 3113836.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';

export default defineCard(3113836, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    description: "During your Main Phase, you can Normal Summon/Set 1 monster in addition to your Normal Summon/Set.",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0);
    },
    operation: (g) => {
    },
  });
}, { name: "Gem-Knight Seraphinite" });
