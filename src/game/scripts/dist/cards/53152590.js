// GENERATED from 53152590.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(53152590, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Once per turn, you can select 1 \"Iron Chain\" monster you control to have it gain 300 ATK and DEF as long as this card is face-up on the field.",
    stat: {
      atk: 300,
      def: 300,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["iron chain"],
        kind: "monster",
        faceUp: true,
      }, t, g));
    },
  });
}, { name: "Iron Chain Coil" });
