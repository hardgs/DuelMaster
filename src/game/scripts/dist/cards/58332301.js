// GENERATED from 58332301.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(58332301, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "attack_declared",
    description: "When this card declares an attack: You can change all Defense Position monsters your opponent controls to face-up Attack Position.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
}, { name: "Evil HERO Dark Gaia" });
