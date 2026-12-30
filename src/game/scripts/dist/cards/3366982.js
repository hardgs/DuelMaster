// GENERATED from 3366982.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(3366982, (c) => {
  c.continuous({
    props: ["direct_attack"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card can attack your opponent directly if the only face-up monsters they control are EARTH, WATER, or FIRE.",
  });
}, { name: "Alligator's Sword Dragon" });
