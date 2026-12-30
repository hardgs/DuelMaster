// GENERATED from 12289247.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, aconcat, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(12289247, (c) => {
  c.ignition({
    description: "Destroy this card: take 1 timegazer magician card (Pendulum approximation).",
    condition: (g) => {
      let $0;
      return (T($0 = g.deck(g.player).some((h) => {
        return h.name.toLowerCase().includes("timegazer magician");
      })) ? $0 : g.extraDeck(g.player).some((h) => {
        return h.name.toLowerCase().includes("timegazer magician");
      }));
    },
    limit: {
      count: 1,
    },
    operation: async (g) => {
      let pool = aconcat(g.deck(g.player), g.extraDeck(g.player)).filter((h) => {
        return h.name.toLowerCase().includes("timegazer magician");
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      g.destroy(g.card);
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Take 1 card",
      });
      if (T(truthy(len(ts)))) {
        if ((T(ts[0].isMonster()) && (g.freeMonsterZones(g.player) > 0))) {
          g.specialSummon(ts[0]);
        } else {
          g.toHand(ts[0]);
          g.shuffle(g.player);
        }
      }
    },
  });
}, { name: "Chronograph Sorcerer" });
