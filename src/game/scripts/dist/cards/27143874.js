// GENERATED from 27143874.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(27143874, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Cannot be destroyed by battle.",
    props: ["indestructible_battle"],
  });
  c.continuous({
    range: ["monster"],
    description: "If this card is targeted for an attack: This card gains 1000 ATK and DEF.",
    stat: {
      atk: 1000,
      def: 1000,
    },
  });
}, { name: "Dino-Sewing" });
