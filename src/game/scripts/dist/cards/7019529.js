// GENERATED from 7019529.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(7019529, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If this card attacks a WIND monster, it gains 1000 ATK during the Damage Step only.",
    stat: {
      atk: 1000,
    },
  });
}, { name: "Insect Soldiers of the Sky" });
