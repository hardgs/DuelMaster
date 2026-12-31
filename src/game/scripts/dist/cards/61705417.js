// GENERATED from 61705417.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(61705417, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Select 1 Spell Card from your opponent's Graveyard. You can use it as your hand until the end of the turn. If you use it, you take 2000 points of damage.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 2000,
        who: "me",
      });
    },
  });
}, { name: "Graverobber" });
