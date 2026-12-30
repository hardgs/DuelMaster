// GENERATED from 37390589.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(37390589, (c) => {
  const pool = (g) => {
    return g.cards({
      player: "both",
      location: "monster",
      faceUp: true,
      filter: (x) => {
        return (x.position === "attack");
      },
    });
  };
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Target 1 face-up Attack Position monster; change it to Defense Position.",
    condition: (g) => {
      return (len(pool(g)) > 0);
    },
    target: async (g) => {
      let t = await g.selectTargets({
        from: pool(g),
        title: "Select 1 monster to switch to Defense Position",
      });
      return (len(t) > 0);
    },
    operation: (g) => {
      let t = g.targets;
      if ((len(t) > 0)) {
        g.changePosition(t[0], "defense");
      }
    },
  });
}, { name: "Kunai with Chain" });
