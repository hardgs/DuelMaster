// GENERATED from 99795159.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(99795159, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Monsters cannot attack face-down Defense Position monsters, but can attack directly if all monsters their opponent controls are face-down Defense Position. All effect damage, and battle damage inflicted by monsters other than \"Ghostrick\" monsters, is halved.",
    operation: (g) => {
    },
  });
}, { name: "Ghostrick Mansion" });
