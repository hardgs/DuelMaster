// GENERATED from 23893227.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(23893227, (c) => {
  c.trigger({
    event: "summoned",
    condition: (g) => {
      let $0;
      return (T($0 = truthy(g.eventCard)) ? (g.eventCard.uid === g.card.uid) : $0);
    },
    description: "When this card is Summoned: add 1 cyber card from your Deck to your hand.",
    condition: (g) => {
      return g.deck(g.player).some((h) => {
        let $0, $1;
        return (T($1 = [["cyber"]].some((nm) => {
          return h.name.toLowerCase().includes(nm);
        })) ? (T($0 = h.isSpell()) ? $0 : h.isTrap()) : $1);
      });
    },
    operation: async (g) => {
      let pool = g.deck(g.player).filter((h) => {
        let $0, $1;
        return (T($1 = [["cyber"]].some((nm) => {
          return h.name.toLowerCase().includes(nm);
        })) ? (T($0 = h.isSpell()) ? $0 : h.isTrap()) : $1);
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Add 1 cyber card to your hand",
      });
      if (T(truthy(len(ts)))) {
        g.toHand(ts);
        g.shuffle(g.player);
      }
    },
  });
}, { name: "Cyber Dragon Core" });
