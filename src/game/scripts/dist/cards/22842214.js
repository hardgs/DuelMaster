// GENERATED from 22842214.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(22842214, (c) => {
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
    description: "This card gains 1000 ATK while equipped with a monster(s) by this effect.",
  });
}, { name: "Sea Lancer" });
