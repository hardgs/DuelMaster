// GENERATED from 12215894.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(12215894, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Deskbot Base",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All \"Deskbot\" monsters on the field gain 500 ATK and DEF.",
    stat: {
      atk: 500,
      def: 500,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        names: ["deskbot"],
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Deskbot Base" });
