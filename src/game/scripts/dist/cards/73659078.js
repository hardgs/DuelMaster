// GENERATED from 73659078.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(73659078, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Non-WATER monsters on the field lose 200 ATK for each Ice Counter on the field.",
    stat: {
      atk: -200,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        attribute: "WATER",
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Snowdust Giant" });
