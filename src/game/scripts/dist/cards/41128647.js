// GENERATED from 41128647.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(41128647, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Dinomic Powerload",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All \"Dinomist\" monsters on the field gain 300 ATK and DEF. If a \"Dinomist\" monster you control battles, your opponent cannot activate cards or effects until the end of the Damage Step.",
    stat: {
      atk: 300,
      def: 300,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        names: ["dinomist"],
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Dinomic Powerload" });
