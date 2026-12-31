// GENERATED from 50615578.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(50615578, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "normal_summoned",
    description: "When this card is Normal Summoned, you can draw a number of cards equal to the number of face-up Defense Position \"Karakuri\" monsters you control.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
}, { name: "Karakuri Ninja mdl 7749 \"Nanashick\"" });
