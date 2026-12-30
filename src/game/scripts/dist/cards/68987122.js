// GENERATED from 68987122.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(68987122, (c) => {
  c.continuous({
    props: ["indestructible_effect"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "Cannot be destroyed by card effects.",
  });
  c.continuous({
    range: ["monster", "spell", "field"],
    props: ["lock_all"],
    description: "Your opponent cannot activate cards or effects in response to this effect's activation.",
  });
}, { name: "Borrelguard Dragon" });
