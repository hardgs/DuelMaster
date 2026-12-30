// GENERATED from 22046459.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(22046459, (c) => {
  c.activate({
    description: "Equip to 1 face-up monster. It gains stats.",
    condition: (g) => {
      return g.cards({
        player: "both",
        location: "monster",
        faceUp: true,
      }).some((h) => {
        return true;
      });
    },
    operation: async (g) => {
      let ts = await g.selectCards({
        from: g.cards({
          player: "both",
          location: "monster",
          faceUp: true,
          filter: (h) => {
            return true;
          },
        }),
        min: 1,
        max: 1,
        title: "Select 1 monster to equip",
      });
      if (T(truthy(len(ts)))) {
        g.setFlag(g.card, "equip", ts[0].uid);
      } else {
        g.destroy(g.card);
      }
    },
  });
  c.continuous({
    range: ["spell"],
    stat: {
      atk: 0,
      def: 0,
    },
    appliesTo: (g, t) => {
      return (t.uid === g.flag(g.card, "equip"));
    },
    description: "It gains stats.",
  });
  c.trigger({
    event: "left_field",
    range: ["spell"],
    mandatory: true,
    condition: (g) => {
      let $0;
      return (T($0 = truthy(g.event.card)) ? (g.event.card.uid === g.flag(g.card, "equip")) : $0);
    },
    operation: (g) => {
      g.destroy(g.card);
    },
  });
  c.continuous({
    range: ["spell"],
    stat: {
      atk: (g, t) => {
        let $0;
        if ((g.lp(g.player) < g.lp(g.opponentOf(g.player)))) {
          return t.baseAtk;
        } else {
          return (T($0 = ((g.lp(g.player) > g.lp(g.opponentOf(g.player))) && (-Math.floor((t.baseAtk / 2))))) ? $0 : 0);
        }
      },
    },
    appliesTo: (g, t) => {
      return (t.uid === g.flag(g.card, "equip"));
    },
    description: "Your LP lower: ATK becomes double its original. Your LP higher: ATK becomes half its original.",
  });
}, { name: "Megamorph" });
