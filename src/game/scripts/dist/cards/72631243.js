// GENERATED from 72631243.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches } from '../kit.js';

export default defineCard(72631243, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Gemini Monsters you control that are being treated as Effect Monsters cannot be destroyed by card effects.",
    props: ["indestructible_effect"],
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        kind: "monster",
      }, t, g));
    },
  });
}, { name: "Energy Bravery" });
