// GENERATED from 21502796.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(21502796, (c) => {
  c.trigger({
    event: "flipped",
    description: "FLIP: Destroy 1 card on the field, then send the top 3 cards of your Deck to the GY.",
    operation: async (g) => {
      let pool = g.cards({
        player: "both",
        location: ["monster", "spell", "field"],
      }).filter((h) => {
        return (h.uid !== g.card.uid);
      });
      if (T(truthy(len(pool)))) {
        let ts = await g.selectCards({
          from: pool,
          min: 1,
          max: 1,
          title: "Destroy 1 card on the field",
        });
        if (T(truthy(len(ts)))) {
          g.destroy(ts);
        }
      }
      g.mill(g.player, 3);
    },
  });
}, { name: "Ryko, Lightsworn Hunter" });
