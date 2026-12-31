// GENERATED from 82112775.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(82112775, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Once per turn, you can discard 1 Spell Card to Special Summon 1 of your removed from play monsters.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: {
          kind: "spell",
        },
      });
    },
  });
}, { name: "D.D.M. - Different Dimension Master" });
