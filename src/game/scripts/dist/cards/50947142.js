// GENERATED from 50947142.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(50947142, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When your opponent activates a monster effect, while you control a Synchro Monster that lists a Synchro Monster as material: Negate the activation, also, after that, Set this card face-down instead of sending it to the GY.",
    condition: (g) => {
      return ((((g.chainLink != null) && (g.chainLink.player !== g.player)) && (g.chainLink.card != null)) && g.chainLink.card.isMonster());
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
      });
      await kit_op(g, {
        op: "setCard",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Scrap-Iron Signal" });
