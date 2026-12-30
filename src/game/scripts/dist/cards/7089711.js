// GENERATED from 7089711.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(7089711, (c) => {
  c.trigger({
    event: "flipped",
    range: ["monster"],
    mandatory: true,
    description: "FLIP: Return 1 monster on the field to the hand.",
    condition: (g) => {
      return (g.event.card === g.card);
    },
    target: async (g) => {
      let t = await g.selectTargets({
        from: g.cards({
          player: "both",
          location: "monster",
        }),
        title: "Select 1 monster to return to the hand",
      });
      return (len(t) > 0);
    },
    operation: (g) => {
      g.toHand(g.targets);
    },
  });
}, { name: "Hane-Hane" });
