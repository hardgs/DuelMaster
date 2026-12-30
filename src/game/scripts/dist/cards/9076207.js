// GENERATED from 9076207.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(9076207, (c) => {
  c.trigger({
    event: "flipped",
    range: ["monster"],
    mandatory: true,
    description: "FLIP: Destroy 1 Spell Card on the field.",
    condition: (g) => {
      return (g.event.card === g.card);
    },
    target: async (g) => {
      let t = await g.selectTargets({
        from: g.cards({
          player: "both",
          location: ["spell", "field"],
          filter: (x) => {
            return x.isSpell();
          },
        }),
        title: "Select 1 Spell to destroy",
      });
      return (len(t) > 0);
    },
    operation: (g) => {
      g.destroy(g.targets);
    },
  });
}, { name: "Armed Ninja" });
