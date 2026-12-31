// GENERATED from 95443805.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(95443805, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Once per turn, you can return 1 other monster you control to the hand, to have this card gain 500 ATK until the End Phase.",
    stat: {
      atk: 500,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Mist Valley Shaman" });
