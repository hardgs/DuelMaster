// GENERATED from 27923575.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(27923575, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "You take no battle damage from that battle.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "noBattleDamage",
        who: "me",
      });
    },
  });
}, { name: "Boo-Boo Game" });
