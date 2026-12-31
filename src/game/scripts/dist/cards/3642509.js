// GENERATED from 3642509.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(3642509, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "fusion_summoned",
    mandatory: true,
    description: "If this card is Fusion Summoned: Halve the ATK and DEF of all face-up monsters your opponent currently controls.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "scaleStat",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        factor: 0.5,
        dur: "permanent",
      });
    },
  });
}, { name: "Elemental HERO Great Tornado" });
