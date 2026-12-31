// GENERATED from 59784896.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(59784896, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If this is the only Monster Card in your control during your Standby Phase, it is changed to Defense Position. You cannot change the position of this card during the same turn.",
    operation: (g) => {
    },
  });
}, { name: "Dark Zebra" });
