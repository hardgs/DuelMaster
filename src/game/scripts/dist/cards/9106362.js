// GENERATED from 9106362.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(9106362, (c) => {
  c.continuous({
    props: ["no_battle_damage"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "you take no battle damage from that battle (even if this card leaves the field).",
  });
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
}, { name: "Performapal Gongato" });
