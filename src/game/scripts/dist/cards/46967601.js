// GENERATED from 46967601.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(46967601, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 1,
    event: "destroyed",
    description: "When the equipped monster is destroyed and this card is sent to the Graveyard, inflict damage to the player who controlled the equipped monster, equal to the monster's original DEF.",
    operation: (g) => {
    },
  });
}, { name: "Cursed Bill" });
