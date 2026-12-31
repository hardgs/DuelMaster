// GENERATED from 35956022.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(35956022, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Acidic Downpour",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All EARTH monsters lose 500 ATK and gain 400 DEF.",
    stat: {
      atk: -500,
      def: 400,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        attribute: "EARTH",
        kind: "monster",
      }, t, g);
    },
  });
}, { name: "Acidic Downpour" });
