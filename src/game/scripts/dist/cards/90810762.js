// GENERATED from 90810762.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(90810762, (c) => {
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
  c.continuous({
    stat: {
      atk: 1000,
      def: 0,
    },
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card gains 1000 ATK.",
  });
}, { name: "Raging Flame Sprite" });
