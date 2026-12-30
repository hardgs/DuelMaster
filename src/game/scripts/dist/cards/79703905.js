// GENERATED from 79703905.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(79703905, (c) => {
  c.continuous({
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card cannot be destroyed by battle.",
  });
}, { name: "Cloudian - Altus" });
