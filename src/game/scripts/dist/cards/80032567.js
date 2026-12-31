// GENERATED from 80032567.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(80032567, (c) => {
  c.continuous({
    range: ["monster"],
    description: "All face-up \"Jurrac\" monsters you control gain 200 ATK for each \"Jurrac\" monster in your Graveyard.",
    stat: {
      atk: 200,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["jurrac"],
        kind: "monster",
        faceUp: true,
      }, t, g));
    },
  });
}, { name: "Jurrac Giganoto" });
