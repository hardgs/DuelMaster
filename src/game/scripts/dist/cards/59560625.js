// GENERATED from 59560625.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(59560625, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "When your opponent targets exactly 1 monster you control (and no other cards) for an attack, or with a Spell/Trap effect: Target another monster you control that would be an appropriate target; that attack/Spell/Trap now targets the new target.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Shift" });
