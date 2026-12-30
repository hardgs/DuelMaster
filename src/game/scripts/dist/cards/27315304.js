// GENERATED from 27315304.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(27315304, (c) => {
  c.trigger({
    event: "summoned",
    condition: (g) => {
      let $0;
      return (T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0);
    },
    description: "When this card is Summoned: return up to 3 cards your opponent controls to the hand.",
    operation: async (g) => {
      let pool = g.cards({
        player: g.opponentOf(g.player),
        location: ["monster", "spell", "field"],
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 3,
        title: "Return up to 3 cards to the hand",
      });
      if (T(truthy(len(ts)))) {
        g.toHand(ts);
      }
    },
  });
}, { name: "Mist Wurm" });
