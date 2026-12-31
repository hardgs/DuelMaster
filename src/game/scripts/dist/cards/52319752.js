// GENERATED from 52319752.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(52319752, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If this card attacks an opponent's monster, this card gains 400 ATK during the Damage Step only.",
    stat: {
      atk: 400,
    },
  });
  c.continuous({
    range: ["monster"],
    description: "If this card is attacked by an opponent's monster, this card loses 400 ATK during the Damage Step only.",
    stat: {
      atk: -400,
    },
  });
}, { name: "Black Veloci" });
