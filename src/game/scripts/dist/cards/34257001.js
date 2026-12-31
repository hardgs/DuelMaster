// GENERATED from 34257001.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(34257001, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If this card attacks, it gains 1200 ATK during the Damage Step only.",
    stat: {
      atk: 1200,
    },
  });
}, { name: "Dash Warrior" });
