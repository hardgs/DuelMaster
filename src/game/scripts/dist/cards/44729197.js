// GENERATED from 44729197.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(44729197, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If this card attacks an opponent's monster, this card gains 500 ATK during the Damage Step only.",
    stat: {
      atk: 500,
    },
  });
  c.continuous({
    range: ["monster"],
    description: "If this card is attacked by an opponent's monster, this card loses 500 ATK during the Damage Step only.",
    stat: {
      atk: -500,
    },
  });
}, { name: "Steamroid" });
