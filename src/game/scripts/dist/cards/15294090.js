// GENERATED from 15294090.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(15294090, (c) => {
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 2,
    event: "destroyed",
    mandatory: true,
    description: "When a \"Destiny HERO\" monster you control is destroyed and sent to the Graveyard by an opponent's card effect: Special Summon, to your side of the field, all \"Destiny HERO\" monsters that were destroyed and sent to either Graveyard this turn.",
    operation: (g) => {
    },
  });
}, { name: "Destiny Mirage" });
