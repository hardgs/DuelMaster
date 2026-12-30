// GENERATED from 37115973.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(37115973, (c) => {
  c.continuous({
    props: ["indestructible_battle"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "Cannot be destroyed by battle with an Xyz Monster.",
  });
}, { name: "Numeral Hunter" });
