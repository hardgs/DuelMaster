// GENERATED from 25262697.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok, kit_target } from '../kit.js';

export default defineCard(25262697, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "attack_declared",
    description: "When this card declares an attack while \"Necrovalley\" is on the field: You can target 1 face-up monster your opponent controls; change that target's battle position.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "opponent",
        filter: {
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Gravekeeper's Assailant" });
