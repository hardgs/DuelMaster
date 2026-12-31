// GENERATED from 95561280.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(95561280, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Poisonous Winds",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "WIND monsters cannot be Special Summoned. All face-up WIND monsters on the field lose 500 ATK.",
    stat: {
      atk: -500,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        attribute: "WIND",
        kind: "monster",
        faceUp: true,
      }, t, g);
    },
  });
}, { name: "Poisonous Winds" });
