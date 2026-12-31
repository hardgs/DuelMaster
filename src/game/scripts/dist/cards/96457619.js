// GENERATED from 96457619.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(96457619, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Xyz Veil",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Face-up Xyz Monsters with Xyz Material cannot be targeted by card effects.",
    props: ["cannot_be_targeted"],
    appliesTo: (g, t) => {
      return kit_matches({
        kind: "monster",
        isXyz: true,
        faceUp: true,
      }, t, g);
    },
  });
}, { name: "Xyz Veil" });
