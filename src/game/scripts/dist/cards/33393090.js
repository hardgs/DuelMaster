// GENERATED from 33393090.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_self_ok } from '../kit.js';

export default defineCard(33393090, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is Summoned (and no other cards): You can activate this effect; your opponent skips their next Draw Phase.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
}, { name: "Yowie" });
