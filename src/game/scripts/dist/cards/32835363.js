// GENERATED from 32835363.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(32835363, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 1,
    event: "activated",
    description: "Once per turn, when a monster(s) is sent from the field to the Graveyard by a card effect: Inflict 800 damage to the owner of the monster(s).",
    operation: (g) => {
    },
  });
}, { name: "Cracking" });
