// GENERATED from 18144507.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(18144507, (c) => {
  c.activate({
    description: "Destroy all Spells/Traps your opponent controls.",
    operation: (g) => {
      g.destroy(g.spellTraps(g.opponentOf(g.player)));
    },
  });
}, { name: "Harpie's Feather Duster" });
