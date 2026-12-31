// GENERATED from 29436665.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(29436665, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Each time a Normal Spell Card is activated, inflict 1000 damage to your opponent immediately after it resolves.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "opponent",
      });
    },
  });
}, { name: "Dark Eradicator Warlock" });
