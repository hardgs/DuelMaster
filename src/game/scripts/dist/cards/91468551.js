// GENERATED from 91468551.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(91468551, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Temple of the Sun",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Face-up monsters you control that were Special Summoned from the Graveyard gain 300 ATK.",
    stat: {
      atk: 300,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        kind: "monster",
        faceUp: true,
      }, t, g));
    },
  });
}, { name: "Temple of the Sun" });
