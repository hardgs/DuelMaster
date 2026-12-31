// GENERATED from 16469012.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(16469012, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "tribute_summoned",
    mandatory: true,
    description: "When this card is Tribute Summoned successfully, your opponent cannot declare an attack during his/her next turn.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
}, { name: "Teva" });
