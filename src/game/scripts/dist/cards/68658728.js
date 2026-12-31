// GENERATED from 68658728.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(68658728, (c) => {
  c.continuous({
    range: ["monster"],
    description: "All FIRE monsters on the field gain 500 ATK.",
    stat: {
      atk: 500,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        attribute: "FIRE",
        kind: "monster",
      }, t, g);
    },
  });
  c.continuous({
    range: ["monster"],
    description: "All WATER monsters on the field lose 400 ATK.",
    stat: {
      atk: -400,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        attribute: "WATER",
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Little Chimera" });
