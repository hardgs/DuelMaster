// GENERATED from 99597615.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(99597615, (c) => {
  c.activate({
    description: "Equip to 1 face-up monster. It gains 700 ATK. When sent from the field to the GY: pay 500 LP; place this card on top of the Deck.",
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
      atk: 700,
      def: 0,
    },
    appliesTo: (g, t) => {
      return (t.uid === g.flag(g.card, "equip"));
    },
    description: "It gains 700 ATK.",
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
  c.trigger({
    event: "sent_to_grave",
    range: ["grave"],
    mandatory: true,
    condition: (g) => {
      return ((g.event.card === g.card) && (g.event.from === "spell"));
    },
    operation: (g) => {
      if ((g.lp(g.player) > 500)) {
        g.damage(g.player, 500, {
          reason: "cost",
        });
        g.toDeck(g.card, {
          position: "top",
        });
      }
    },
  });
}, { name: "Malevolent Nuzzler" });
