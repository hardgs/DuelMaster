// GENERATED from 60303245.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(60303245, (c) => {
  c.quick({
    description: "Tribute this card: 1 monster you control cannot be destroyed by your opponent's card effects this turn.",
    condition: (g) => {
      return (len(g.monsters(g.player).filter((h) => {
        return (h.uid !== g.card.uid);
      })) > 0);
    },
    cost: (g) => {
      g.sendToGrave(g.card, {
        reason: "tribute",
      });
    },
    operation: async (g) => {
      let pool = g.monsters(g.player);
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Protect 1 monster",
      });
      if (T(truthy(len(ts)))) {
        g.addProp(ts[0], "indestructible_effect", {
          duration: "end_turn",
        });
      }
    },
  });
}, { name: "Salamangreat Almiraj" });
