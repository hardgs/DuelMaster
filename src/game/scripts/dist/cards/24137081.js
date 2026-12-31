// GENERATED from 24137081.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(24137081, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card can attack your opponent directly.",
    props: ["direct_attack"],
  });
  c.continuous({
    range: ["monster"],
    description: "Each time this card inflicts Battle Damage to your opponent by a direct attack: This card gains 1000 ATK.",
    stat: {
      atk: 1000,
    },
  });
}, { name: "Drill Barnacle" });
