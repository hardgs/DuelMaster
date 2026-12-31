// GENERATED from 74439492.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(74439492, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Scrap Sheen",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Select 1 face-up \"Scrap\" monster you control and destroy it. All face-up \"Scrap\" monsters you control gain 1000 ATK until the End Phase.",
    stat: {
      atk: 1000,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["scrap"],
        kind: "monster",
        faceUp: true,
      }, t, g));
    },
  });
}, { name: "Scrap Sheen" });
