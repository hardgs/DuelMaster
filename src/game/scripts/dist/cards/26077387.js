// GENERATED from 26077387.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(26077387, (c) => {
  c.quick({
    description: "Tribute this card: Special Summon 1 \"Sky Striker Ace\" monster from your Extra Deck.",
    condition: (g) => {
      return ((g.freeMonsterZones(g.player) > 0) && g.extraDeck(g.player).some((h) => {
        return h.name.toLowerCase().includes("sky striker ace");
      }));
    },
    cost: (g) => {
      g.sendToGrave(g.card, {
        reason: "tribute",
      });
    },
    operation: async (g) => {
      let pool = g.extraDeck(g.player).filter((h) => {
        return h.name.toLowerCase().includes("sky striker ace");
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Special Summon 1 Sky Striker Ace",
      });
      if (T(truthy(len(ts)))) {
        g.specialSummon(ts[0]);
      }
    },
  });
}, { name: "Sky Striker Ace - Raye" });
