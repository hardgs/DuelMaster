// GENERATED from 52675689.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(52675689, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "When this monster is summoned (excluding Special Summon), select 1 of your opponent's monsters. As long as this card remains face-up on the field, the selected monster cannot attack.",
    operation: (g) => {
    },
  });
}, { name: "Invitation to a Dark Sleep" });
