// GENERATED from 14391920.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(14391920, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 2,
    event: "attack_declared",
    description: "When you take 3000 or more Battle Damage from 1 attack, you can activate this card. Remove all monsters in each player's Deck and Graveyard from play.",
    operation: (g) => {
    },
  });
}, { name: "Inferno Tempest" });
