// GENERATED from 94773007.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(94773007, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "attack_declared",
    mandatory: true,
    description: "When this card declares an attack: Toss a coin and call it. If you call it wrong, lose half your Life Points.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
}, { name: "Jirai Gumo" });
