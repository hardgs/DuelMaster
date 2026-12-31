// GENERATED from 95382988.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(95382988, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Apply these effects to all cards your opponent controls in the same column as your \"Regenesis\" monsters.",
    operation: (g) => {
    },
  });
}, { name: "Regenesis Commands" });
