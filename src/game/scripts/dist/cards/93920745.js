// GENERATED from 93920745.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(93920745, (c) => {
  c.trigger({
    event: "flipped",
    description: "FLIP: Return up to 2 monsters on the field to the hand.",
    operation: async (g) => {
      let pool = g.monsters("both").filter((h) => {
        return (h.uid !== g.card.uid);
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 2,
        title: "Return up to 2 monsters to the hand",
      });
      if (T(truthy(len(ts)))) {
        g.toHand(ts);
      }
    },
  });
}, { name: "Penguin Soldier" });
