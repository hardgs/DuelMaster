// GENERATED from 32933942.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(32933942, (c) => {
  c.continuous({
    props: ["direct_attack"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card can attack your opponent directly, but when it uses this effect, any Battle Damage it inflicts to your opponent is halved.",
  });
}, { name: "Crystal Beast Amethyst Cat" });
