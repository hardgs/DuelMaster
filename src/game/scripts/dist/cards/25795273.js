// GENERATED from 25795273.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(25795273, (c) => {
  c.continuous({
    range: ["monster"],
    description: "All monsters on the field lose ATK and DEF equal to their own Level/Rank x 300.",
    stat: {
      atk: (g, t) => {
        return (-300 * ((t.level != null && t.level !== false) ? t.level : 0));
      },
      def: (g, t) => {
        return (-300 * ((t.level != null && t.level !== false) ? t.level : 0));
      },
    },
    appliesTo: (g, t) => {
      return t.isMonster();
    },
  });
}, { name: "Al-Lumi'raj" });
