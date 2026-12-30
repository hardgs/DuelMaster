// GENERATED from 5318639.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(5318639, (c) => {
  const pool = (g) => {
    return g.cards({
      player: "both",
      location: ["spell", "field"],
      filter: (x) => {
        return (x !== g.card);
      },
    });
  };
  c.activate({
    speed: 2,
    description: "Target 1 Spell/Trap on the field; destroy it.",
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
}, { name: "Mystical Space Typhoon" });
