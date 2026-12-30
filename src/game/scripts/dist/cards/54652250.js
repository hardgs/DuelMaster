// GENERATED from 54652250.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(54652250, (c) => {
  c.trigger({
    event: "flipped",
    range: ["monster"],
    mandatory: true,
    description: "FLIP: Target 1 monster on the field; destroy it.",
    condition: (g) => {
      return (g.event.card === g.card);
    },
    target: async (g) => {
      let t = await g.selectTargets({
        from: g.cards({
          player: "both",
          location: "monster",
        }),
        title: "Select 1 monster to destroy",
      });
      return (len(t) > 0);
    },
    operation: (g) => {
      g.destroy(g.targets);
    },
  });
}, { name: "Man-Eater Bug" });
