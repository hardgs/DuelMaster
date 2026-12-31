// GENERATED from 47395382.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(47395382, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "synchro_summoned",
    description: "When this card is Synchro Summoned: You can draw until you have 2 cards in your hand.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
}, { name: "Fabled Ragin" });
