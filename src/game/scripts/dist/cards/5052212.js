// GENERATED from 5052212.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(5052212, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Remove from play 1 Tuner monster from your Graveyard. Target face-up monster you control gains ATK equal to the removed monster's ATK.",
    operation: (g) => {
    },
  });
}, { name: "Battle Tuned" });
