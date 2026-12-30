// GENERATED from 10526791.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(10526791, (c) => {
  c.continuous({
    props: ["attack_all"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card can attack every monster your opponent controls (one attack on each monster per Battle Phase).",
  });
}, { name: "Elemental HERO Wildedge" });
