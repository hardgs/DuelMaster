// GENERATED from 19096726.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(19096726, (c) => {
  c.quick({
    range: ["monster", "hand"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When your opponent activates a monster effect, while you control a Fusion Monster that mentions \"Fallen of Albaz\" as material (Quick Effect): You can send this card from your hand or face-up field to the GY; negate that effect.",
    condition: (g) => {
      return (((((g.chainLink != null) && (g.chainLink.player !== g.player)) && (g.chainLink.card != null)) && g.chainLink.card.isMonster()) && (len(kit_candidates({
        t: "cards",
        who: "me",
        where: "field",
        filter: {
          names: ["fallen of albaz"],
          kind: "monster",
          isFusion: true,
        },
      }, g)) > 0));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
      });
    },
  });
  c.trigger({
    range: ["banished"],
    speed: 1,
    event: "banished",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is banished: You can add from your Deck to your hand, 1 \"Fallen of Albaz\", or 1 monster that mentions it, except \"Tri-Brigade Mercourier\".",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
}, { name: "Tri-Brigade Mercourier" });
