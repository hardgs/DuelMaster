// GENERATED from 94622638.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(94622638, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Other face-up monsters you control with the same Attribute as this card gain 500 ATK.",
    stat: {
      atk: 500,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        kind: "monster",
        faceUp: true,
      }, t, g));
    },
  });
}, { name: "Genex Ally Powercell" });
