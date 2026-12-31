// GENERATED from 1362589.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(1362589, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If this card attacks, it is changed to Defense Position at the end of the Damage Step.",
    operation: (g) => {
    },
  });
}, { name: "Photon Crusher" });
