// GENERATED from 10080320.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(10080320, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Jurassic World",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All Dinosaur-Type monsters gain 300 ATK and DEF.",
    stat: {
      atk: 300,
      def: 300,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        race: "Dinosaur",
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Jurassic World" });
