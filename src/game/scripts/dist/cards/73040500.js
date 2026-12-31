// GENERATED from 73040500.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(73040500, (c) => {
  c.continuous({
    range: ["monster"],
    description: "While you have 2 or less cards in your hand, all face-up \"Fabled\" monsters you control gain 400 ATK.",
    stat: {
      atk: 400,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["fabled"],
        kind: "monster",
        faceUp: true,
      }, t, g));
    },
  });
}, { name: "Fabled Urustos" });
