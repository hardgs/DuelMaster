// GENERATED from 90557975.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(90557975, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Remove all Fog Counters from the field. Inflict 300 damage to your opponent for each Fog Counter you removed.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 300,
        who: "opponent",
      });
    },
  });
}, { name: "Updraft" });
