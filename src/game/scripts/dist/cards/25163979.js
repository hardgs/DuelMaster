// GENERATED from 25163979.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(25163979, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can activate 1 of these effects; ● Move 1 \"Knightmare\" monster you control to another of your Main Monster Zones.",
    operation: (g) => {
    },
  });
}, { name: "World Legacy's Nightmare" });
