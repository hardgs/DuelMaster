// GENERATED from 45986603.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, tostr, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(45986603, (c) => {
  c.activate({
    description: "Equip to 1 face-up monster (a). It gains stats. While equipped, that monster cannot attack or change its battle position (control-change approximation).",
    condition: (g) => {
      return g.cards({
        player: "both",
        location: "monster",
        faceUp: true,
      }).some((h) => {
        let $0, $1;
        return (true && (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "a"));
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
            return (true && (tostr((T($1 = (T($0 = truthy(h.race)) ? h.race : $0)) ? $1 : "")).toLowerCase() === "a"));
          },
        }),
        min: 1,
        max: 1,
        title: "Select 1 monster to equip",
      });
      if (T(truthy(len(ts)))) {
        g.setFlag(g.card, "equip", ts[0].uid);
        g.setFlag(g.card, "steal", true);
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
  c.continuous({
    range: ["spell"],
    props: ["cannot_attack", "cannot_change_position"],
    appliesTo: (g, t) => {
      return ((t.uid === g.flag(g.card, "equip")) && g.flag(g.card, "steal"));
    },
    description: "The equipped monster cannot attack or change its battle position.",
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
}, { name: "Snatch Steal" });
