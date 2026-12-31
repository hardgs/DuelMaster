// GENERATED from 67629977.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(67629977, (c) => {
  c.continuous({
    range: ["monster"],
    description: "All LIGHT monsters on the field gain 500 ATK, also all DARK monsters on the field lose 400 ATK.",
    stat: {
      atk: 500,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        attribute: "LIGHT",
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Hoshiningen" });
