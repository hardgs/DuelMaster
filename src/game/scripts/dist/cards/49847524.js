// GENERATED from 49847524.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(49847524, (c) => {
  c.continuous({
    range: ["monster"],
    description: "All Link Monsters you control gain 800 ATK.",
    stat: {
      atk: 800,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        kind: "monster",
        isLink: true,
      }, t, g));
    },
  });
}, { name: "Flame Administrator" });
