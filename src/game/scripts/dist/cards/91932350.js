// GENERATED from 91932350.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(91932350, (c) => {
  c.continuous({
    range: ["monster"],
    description: "All WIND monsters gain 300 ATK.",
    stat: {
      atk: 300,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        attribute: "WIND",
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Harpie Lady 1" });
