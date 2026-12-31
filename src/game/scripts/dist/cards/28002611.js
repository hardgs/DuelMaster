// GENERATED from 28002611.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(28002611, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Once per turn, you can send any number of \"Morphtronic\" monsters from your hand to the Graveyard to have this card gain 800 ATK for each.",
    stat: {
      atk: 800,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["morphtronic"],
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Gadget Hauler" });
