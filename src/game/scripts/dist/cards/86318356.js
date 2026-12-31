// GENERATED from 86318356.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(86318356, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Sogen",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All Warrior and Beast-Warrior monsters on the field gain 200 ATK/DEF.",
    stat: {
      atk: 200,
      def: 200,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        race: "Beast-Warrior",
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Sogen" });
