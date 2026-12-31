// GENERATED from 5373478.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(5373478, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If this card attacks an opponent's monster, it gains 300 ATK during the Damage Step only.",
    stat: {
      atk: 300,
    },
  });
}, { name: "Cyber Dragon Zwei" });
