// GENERATED from 11390349.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(11390349, (c) => {
  c.continuous({
    range: ["monster"],
    description: "All face-up monsters your opponent controls lose 300 ATK and DEF for each face-up \"Naturia\" monster you control.",
    stat: {
      atk: -300,
      def: -300,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && kit_matches({
        names: ["naturia"],
        kind: "monster",
        faceUp: true,
      }, t, g));
    },
  });
}, { name: "Naturia Fruitfly" });
