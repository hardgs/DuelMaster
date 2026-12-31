// GENERATED from 18654201.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(18654201, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "When a monster is returned from the field to the owner's hand, the owner of the returned monster selects and sends 1 card in their hand to the Graveyard.",
    operation: (g) => {
    },
  });
}, { name: "Criosphinx" });
