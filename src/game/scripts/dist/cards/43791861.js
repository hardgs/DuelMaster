// GENERATED from 43791861.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(43791861, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If this card attacks an opponent's monster, this card gains 300 ATK during the Damage Step only.",
    stat: {
      atk: 300,
    },
  });
}, { name: "Phoenix Beast Gairuda" });
