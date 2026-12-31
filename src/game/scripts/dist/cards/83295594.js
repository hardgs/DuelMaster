// GENERATED from 83295594.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';

export default defineCard(83295594, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    description: "During your opponent's Main Phase, you can: Immediately after this effect resolves, Synchro Summon using this card you control (this is a Quick Effect).",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? !((g.isMyTurn != null && g.isMyTurn !== false)) : $0);
    },
    operation: (g) => {
    },
  });
}, { name: "Steam Synchron" });
