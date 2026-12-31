// GENERATED from 87880531.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(87880531, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "(This card is not treated as a \"Fusion\" card.)\nIf your opponent controls a monster: Pay 1000 LP, then target 1 Level 7 or higher Spellcaster monster you control; this turn, it must attack all monsters your opponent controls once each, also other monsters you control cannot attack. The effects of mon",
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
          race: "Spellcaster",
          kind: "monster",
          levelMin: 7,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Diffusion Wave-Motion" });
