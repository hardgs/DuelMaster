// GENERATED from 22702055.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(22702055, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Umi",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All Fish, Sea Serpent, Thunder, and Aqua monsters on the field gain 200 ATK/DEF, also all Machine and Pyro monsters on the field lose 200 ATK/DEF.",
    stat: {
      atk: 200,
      def: 200,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        race: "Sea Serpent",
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Umi" });
