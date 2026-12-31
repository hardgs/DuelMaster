// GENERATED from 19384334.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(19384334, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Molten Destruction",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All FIRE monsters gain 500 ATK and lose 400 DEF.",
    stat: {
      atk: 500,
      def: -400,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        attribute: "FIRE",
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Molten Destruction" });
