// GENERATED from 53623827.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(53623827, (c) => {
  c.continuous({
    range: ["monster"],
    description: "All face-up Synchro Monsters you control gain 600 ATK.",
    stat: {
      atk: 600,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        kind: "monster",
        isSynchro: true,
        faceUp: true,
      }, t, g));
    },
  });
}, { name: "Top Runner" });
