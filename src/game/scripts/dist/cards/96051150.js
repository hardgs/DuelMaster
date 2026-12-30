// GENERATED from 96051150.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(96051150, (c) => {
  c.continuous({
    props: ["cannot_be_targeted"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "Your opponent cannot target this card with card effects.",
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
    description: "this card cannot be destroyed by card effects this turn.",
  });
}, { name: "Hazy Flame Mantikor" });
