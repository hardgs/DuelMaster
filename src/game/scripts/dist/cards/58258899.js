// GENERATED from 58258899.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(58258899, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "TGX300",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "All face-up monsters you control gain 300 ATK for each \"T.G.\" monster you control.",
    stat: {
      atk: 300,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["t.g."],
        kind: "monster",
        faceUp: true,
      }, t, g));
    },
  });
}, { name: "TGX300" });
