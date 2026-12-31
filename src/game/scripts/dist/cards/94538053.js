// GENERATED from 94538053.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(94538053, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If this card attacks an opponent's monster, this card gains 400 ATK during the Damage Step only.",
    stat: {
      atk: 400,
    },
  });
}, { name: "Max Warrior" });
