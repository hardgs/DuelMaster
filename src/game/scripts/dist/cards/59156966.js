// GENERATED from 59156966.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(59156966, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Golden Gearbox",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Select 1 face-up \"Karakuri\" monster on the field. It gains 500 ATK and 1500 DEF, until the End Phase.",
    stat: {
      atk: 500,
      def: 1500,
    },
  });
}, { name: "Golden Gearbox" });
