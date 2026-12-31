// GENERATED from 847915.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(847915, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Number Wall",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Activate only if you control a \"Number\" monster. \"Number\" monsters on the field cannot be destroyed by card effects, and cannot be destroyed by battle except with another \"Number\" monster. When a \"Number\" monster you control is destroyed, destroy this card.",
    props: ["indestructible_effect"],
    appliesTo: (g, t) => {
      return kit_matches({
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Number Wall" });
