// GENERATED from 12580477.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(12580477, (c) => {
  c.activate({
    description: "Destroy all monsters your opponent controls.",
    condition: (g) => {
      return (len(g.monsters(g.opponent)) > 0);
    },
    operation: (g) => {
      g.destroy(g.monsters(g.opponent));
    },
  });
}, { name: "Raigeki" });
