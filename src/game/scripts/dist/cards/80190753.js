// GENERATED from 80190753.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(80190753, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Other Plant monsters on the field cannot be destroyed by card effects.",
    props: ["indestructible_effect"],
    appliesTo: (g, t) => {
      return kit_matches({
        race: "Plant",
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Talaya, Princess of Cherry Blossoms" });
