// GENERATED from 3576031.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(3576031, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Crystolic Potential",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All \"Crystron\" monsters you control gain 300 ATK and DEF.",
    stat: {
      atk: 300,
      def: 300,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["crystron"],
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Crystolic Potential" });
