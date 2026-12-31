// GENERATED from 12644061.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(12644061, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "All \"Crystal Beast\" monsters on the field and in the GY become DARK. If an \"Ultimate Crystal\" monster attacks, negate the effects of the attack target during that Battle Phase. During damage calculation, if a \"Crystal Beast\" monster you control battles and you would take damage: You can send 1 \"Crys",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: ["deck", "grave"],
        who: "me",
        filter: {
          names: ["crystal beast"],
          race: "Beast",
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Advanced Dark" });
