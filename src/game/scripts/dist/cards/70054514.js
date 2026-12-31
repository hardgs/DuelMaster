// GENERATED from 70054514.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(70054514, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "destroyed",
    description: "When this card on the field is destroyed by a card effect and sent to the Graveyard, the owner of this card draws 1 card.",
    operation: (g) => {
    },
  });
}, { name: "Darksea Float" });
