// GENERATED from 14146794.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(14146794, (c) => {
  c.continuous({
    props: ["no_battle_damage"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "you take no battle damage from that battle.",
  });
}, { name: "Donyoribo @Ignister" });
