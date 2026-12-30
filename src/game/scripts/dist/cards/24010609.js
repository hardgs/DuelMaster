// GENERATED from 24010609.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(24010609, (c) => {
  c.ignition({
    range: ["spell"],
    description: "Once per turn: target 1 other card you control; send it to the GY.",
    condition: (g) => {
      return (len(g.cards({
        player: g.player,
        location: ["monster", "spell", "field"],
      }).filter((h) => {
        return (h.uid !== g.card.uid);
      })) > 0);
    },
    limit: {
      count: 1,
    },
    operation: async (g) => {
      let pool = g.cards({
        player: g.player,
        location: ["monster", "spell", "field"],
      }).filter((h) => {
        return (h.uid !== g.card.uid);
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Send 1 of your cards to the GY",
      });
      if (T(truthy(len(ts)))) {
        g.sendToGrave(ts);
      }
    },
  });
}, { name: "Sky Striker Mecha Modules - Multirole" });
