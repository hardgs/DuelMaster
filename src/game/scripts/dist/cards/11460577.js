// GENERATED from 11460577.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(11460577, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If this card attacks your opponent directly, it gains 500 ATK during the Damage Step only.",
    stat: {
      atk: 500,
    },
  });
}, { name: "Etoile Cyber" });
