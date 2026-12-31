// GENERATED from 10002346.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(10002346, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Face-up monsters you control gain 200 ATK and DEF for each Xyz Material attached to this card.",
    stat: {
      atk: 200,
      def: 200,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        kind: "monster",
        isXyz: true,
        faceUp: true,
      }, t, g));
    },
  });
}, { name: "Gachi Gachi Gantetsu" });
