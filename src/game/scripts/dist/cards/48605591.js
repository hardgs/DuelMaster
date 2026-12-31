// GENERATED from 48605591.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(48605591, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Activate this card if your opponent controls 3 or fewer monsters and 3 or fewer Spell/Trap Cards, while you control no other cards. Cards cannot be placed on the field if it would give any player more than 3 monsters or more than 3 Spell/Trap Cards on their field.",
    condition: (g) => {
      return ((len(g.monsters(g.player)) + len(g.spellTraps(g.player))) === 1);
    },
    operation: (g) => {
    },
  });
}, { name: "Terminal World NEXT" });
