// GENERATED from 16114248.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(16114248, (c) => {
  c.continuous({
    props: ["direct_attack"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card can attack your opponent directly.",
  });
}, { name: "Pair Cycroid" });
