// GENERATED from 15894048.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(15894048, (c) => {
  c.continuous({
    props: ["attack_all"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "This card can attack all monsters your opponent controls, once each.",
  });
}, { name: "Ultimate Tyranno" });
