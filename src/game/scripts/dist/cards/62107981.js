// GENERATED from 62107981.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(62107981, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Each time this card inflicts Battle Damage to your opponent: It gains 100 ATK and loses 100 DEF.",
    stat: {
      atk: 100,
    },
  });
  c.continuous({
    range: ["monster"],
    description: "While you control another face-up \"Elemental HERO\" monster, your opponent cannot target this card for an attack, and this card can attack your opponent directly.",
    props: ["direct_attack"],
  });
}, { name: "Elemental HERO Knospe" });
