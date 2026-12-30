// GENERATED from 87054946.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(87054946, (c) => {
  c.continuous({
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "Cannot be destroyed by battle.",
  });
  c.continuous({
    props: ["indestructible_effect"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "Cannot be destroyed by card effects, also it gains 1200 ATK.",
  });
}, { name: "Nephthys, the Sacred Flame" });
