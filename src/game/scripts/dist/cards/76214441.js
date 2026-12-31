// GENERATED from 76214441.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(76214441, (c) => {
  c.quick({
    range: ["monster"],
    speed: 3,
    description: "When your opponent activates a card's effect that inflicts damage, you can discard this card to negate its activation and destroy it.",
    condition: (g) => {
      return ((g.chainLink != null) && (g.chainLink.player !== g.player));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Lifeforce Harmonizer" });
