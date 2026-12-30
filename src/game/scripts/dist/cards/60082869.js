// GENERATED from 60082869.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(60082869, (c) => {
  const pool = (g) => {
    return g.spellTraps(g.opponent);
  };
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Target 1 Spell/Trap your opponent controls; destroy it.",
    condition: (g) => {
      return (len(pool(g)) > 0);
    },
    target: async (g) => {
      let t = await g.selectTargets({
        from: pool(g),
        title: "Select 1 Spell/Trap to destroy",
      });
      return (len(t) > 0);
    },
    operation: (g) => {
      g.destroy(g.targets);
    },
  });
}, { name: "Dust Tornado" });
