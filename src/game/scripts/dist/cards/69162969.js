// GENERATED from 69162969.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';

export default defineCard(69162969, (c) => {
  const faceUp = (x) => {
    return x.faceUp;
  };
  c.activate({
    description: "Discard 1 card: destroy all face-up monsters your opponent controls.",
    condition: (g) => {
      return ((len(g.hand(g.player)) >= 2) && (len(g.monsters(g.opponent, faceUp)) > 0));
    },
    cost: async (g) => {
      let d = await g.selectCards({
        from: g.hand(g.player),
        title: "Discard 1 card",
      });
      if ((len(d) === 0)) {
        return false;
      }
      g.discard(d, {
        reason: "cost",
      });
    },
    operation: (g) => {
      g.destroy(g.monsters(g.opponent, faceUp));
    },
  });
}, { name: "Lightning Vortex" });
