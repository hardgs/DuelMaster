// GENERATED from 89547299.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(89547299, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Once per turn you can pay 600 Life Points to have all face-up Psychic-Type monsters gain 500 ATK during this turn.",
    stat: {
      atk: 500,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        race: "Psychic",
        kind: "monster",
        faceUp: true,
      }, t, g);
    },
  });
}, { name: "Power Injector" });
