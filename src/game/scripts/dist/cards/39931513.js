// GENERATED from 39931513.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_applies } from '../kit.js';

export default defineCard(39931513, (c) => {
  c.continuous({
    props: ["no_battle_damage"],
    appliesTo: (g, t) => {
      return kit_applies(g, t, {
        sel: {
          t: "self",
        },
      });
    },
    description: "You take no battle damage from battles involving your FIRE Dragon monsters.",
  });
}, { name: "Tenpai Dragon Paidra" });
