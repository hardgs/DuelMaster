// GENERATED from 51225407.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(51225407, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Mayakashi Winter",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Monsters your opponent controls lose 100 ATK/DEF for each \"Mayakashi\" monster with a different name in your GY.",
    stat: {
      atk: -100,
      def: -100,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && kit_matches({
        names: ["mayakashi"],
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Mayakashi Winter" });
