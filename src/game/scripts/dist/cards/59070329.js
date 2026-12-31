// GENERATED from 59070329.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(59070329, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Utopian Aura",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Detach 1 Xyz Material from a monster you control; the face-up Xyz Monsters you currently control cannot be destroyed by card effects until the End Phase.",
    props: ["indestructible_effect"],
    appliesTo: (g, t) => {
      return kit_matches({
        kind: "monster",
        isXyz: true,
        faceUp: true,
      }, t, g);
    },
  });
}, { name: "Utopian Aura" });
