// GENERATED from 3784434.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(3784434, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If this card attacks the monster in its same column, this card gains 500 ATK during the Damage Step.",
    stat: {
      atk: 500,
    },
  });
}, { name: "Rampaging Rhynos" });
