// GENERATED from 38811586.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(38811586, (c) => {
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
}, { name: "Albion the Sanctifire Dragon" });
