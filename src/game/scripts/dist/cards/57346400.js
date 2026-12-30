// GENERATED from 57346400.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(57346400, (c) => {
  c.continuous({
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "Your opponent cannot Special Summon for the rest of this turn.",
  });
}, { name: "Guard Dog" });
