// GENERATED from 23424603.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(23424603, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Wasteland",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All Dinosaur, Zombie, and Rock monsters on the field gain 200 ATK/DEF.",
    stat: {
      atk: 200,
      def: 200,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        race: "Zombie",
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Wasteland" });
