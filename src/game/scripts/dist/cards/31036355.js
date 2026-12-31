// GENERATED from 31036355.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(31036355, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Each player chooses 1 monster they control and switches control of those monsters with each other. Those monsters cannot change their battle positions for the rest of this turn.",
    operation: (g) => {
    },
  });
}, { name: "Creature Swap" });
