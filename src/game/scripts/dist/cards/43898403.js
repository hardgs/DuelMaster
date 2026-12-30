// GENERATED from 43898403.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(43898403, (c) => {
  c.activate({
    speed: 1,
    description: "Target up to 2 Spell/Traps on the field; destroy them.",
    condition: (g) => {
      return (len(g.spellTraps("both")) > 0);
    },
    operation: async (g) => {
      let pool = g.spellTraps("both");
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 2,
        title: "Destroy Spell/Traps (max 2)",
      });
      if (T(truthy(len(ts)))) {
        g.destroy(ts);
      }
    },
  });
}, { name: "Twin Twisters" });
