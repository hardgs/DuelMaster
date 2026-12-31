// GENERATED from 95600067.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(95600067, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If this card attacks an opponent's monster, it gains 400 ATK during the Damage Step only.",
    stat: {
      atk: 400,
    },
  });
}, { name: "Crystal Beast Topaz Tiger" });
