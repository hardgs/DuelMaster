// GENERATED from 65726770.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(65726770, (c) => {
  c.quick({
    range: ["monster"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When your opponent activates a Spell Card or effect, while you control \"Shining Sarcophagus\" (Quick Effect): You can negate the activation, and if you do, increase this card's Level by 1.",
    condition: (g) => {
      return ((((g.chainLink != null) && (g.chainLink.player !== g.player)) && (g.chainLink.card != null)) && g.chainLink.card.isSpell());
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
      });
      await kit_op(g, {
        op: "level",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        delta: 1,
        dur: "end_turn",
      });
    },
  });
}, { name: "Silent Magician Zero" });
