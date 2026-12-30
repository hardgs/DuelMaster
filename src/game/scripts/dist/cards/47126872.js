// GENERATED from 47126872.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(47126872, (c) => {
  c.trigger({
    event: "special_summoned",
    description: "When this card is Special Summoned: banish 1 face-up card your opponent controls.",
    condition: (g) => {
      let $0, $1;
      return (T($1 = truthy((T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0))) ? (len(g.cards({
        player: g.opponentOf(g.player),
        location: ["monster", "spell", "field"],
        faceUp: true,
      })) > 0) : $1);
    },
    operation: async (g) => {
      let pool = g.cards({
        player: g.opponentOf(g.player),
        location: ["monster", "spell", "field"],
        faceUp: true,
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Banish 1 face-up card",
      });
      if (T(truthy(len(ts)))) {
        g.banish(ts[0]);
      }
    },
  });
}, { name: "Space-Time Police" });
