// GENERATED from 39672388.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok, kit_target } from '../kit.js';

export default defineCard(39672388, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    description: "When this card is Special Summoned by the effect of an \"Evoltile\" monster: You can target 1 face-up monster on the field; increase that target's Level by up to 2.",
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
        who: "both",
        filter: {
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Evolsaur Darwino" });
