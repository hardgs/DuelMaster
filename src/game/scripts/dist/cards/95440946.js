// GENERATED from 95440946.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T, len, truthy } from '../../../scripting/lua-rt.js';

export default defineCard(95440946, (c) => {
  c.ignition({
    description: "Send this card and 1 Spell/Trap from your hand to the GY: send 1 card on the field to the GY.",
    condition: (g) => {
      let $0;
      return (T($0 = g.hand(g.player).some((h) => {
        let $0;
        return (T($0 = h.isSpell()) ? $0 : h.isTrap());
      })) ? (len(g.cards({
        player: "both",
        location: ["monster", "spell", "field"],
      }).filter((h) => {
        return (h.uid !== g.card.uid);
      })) > 0) : $0);
    },
    limit: {
      count: 1,
    },
    cost: async (g) => {
      let pool = g.hand(g.player).filter((h) => {
        let $0;
        return (T($0 = h.isSpell()) ? $0 : h.isTrap());
      });
      if (!(T(truthy(len(pool))))) {
        return false;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Send 1 Spell/Trap from your hand to the GY",
      });
      if (!(T(truthy(len(ts))))) {
        return false;
      }
      g.sendToGrave(ts[0], {
        reason: "cost",
      });
      g.sendToGrave(g.card, {
        reason: "cost",
      });
    },
    operation: async (g) => {
      let pool = g.cards({
        player: "both",
        location: ["monster", "spell", "field"],
      });
      if (!(T(truthy(len(pool))))) {
        return;
      }
      let ts = await g.selectCards({
        from: pool,
        min: 1,
        max: 1,
        title: "Send 1 card on the field to the GY",
      });
      if (T(truthy(len(ts)))) {
        g.sendToGrave(ts);
      }
    },
  });
}, { name: "Eldlich the Golden Lord" });
