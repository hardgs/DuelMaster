// GENERATED from 55226821.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(55226821, (c) => {
  c.activate({
    description: "Equip to 1 face-up monster (warrior). It gains 800 ATK.",
    condition: (g) => {
      return g.cards({
        player: "both",
        location: "monster",
        faceUp: true,
      }).some((h) => {
        let $0, $1;
        return (true && (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "warrior"));
      });
    },
    operation: async (g) => {
      let ts = await g.selectCards({
        from: g.cards({
          player: "both",
          location: "monster",
          faceUp: true,
          filter: (h) => {
            let $0, $1;
            return (true && (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "warrior"));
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
      atk: 800,
      def: 0,
    },
    appliesTo: (g, t) => {
      return (t.uid === g.flag(g.card, "equip"));
    },
    description: "It gains 800 ATK.",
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
      atk: -500,
    },
    appliesTo: (g, t) => {
      let $0, $1, $2;
      return (T($2 = g.monsters("both").some((h) => {
        return (h.uid === t.uid);
      })) ? (tostr((T($1 = (T($0 = truthy(t.attribute)) ? t.attribute : $0)) ? $1 : "")).toLowerCase() === "water") : $2);
    },
    description: "All WATER monsters lose 500 ATK.",
  });
}, { name: "Lightning Blade" });
