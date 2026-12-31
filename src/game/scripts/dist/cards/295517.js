// GENERATED from 295517.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(295517, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "A Legendary Ocean",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All WATER monsters on the field gain 200 ATK/DEF. Reduce the Level of all WATER monsters in both players' hands and on the field by 1.",
    stat: {
      atk: 200,
      def: 200,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        attribute: "WATER",
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "A Legendary Ocean" });
