// GENERATED from 31560081.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(31560081, (c) => {
  c.trigger({
    event: "flipped",
    range: ["monster"],
    mandatory: true,
    description: "FLIP: Add 1 Spell from your Graveyard to your hand.",
    condition: (g) => {
      return (g.event.card === g.card);
    },
    target: async (g) => {
      let t = await g.selectTargets({
        from: g.grave(g.player, (x) => {
          return x.isSpell();
        }),
        title: "Select 1 Spell to add to your hand",
      });
      return (len(t) > 0);
    },
    operation: (g) => {
      g.toHand(g.targets);
    },
  });
}, { name: "Magician of Faith" });
