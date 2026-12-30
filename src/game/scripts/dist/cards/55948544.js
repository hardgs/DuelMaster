// GENERATED from 55948544.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(55948544, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "your opponent cannot Normal Summon, Set, Flip Summon, or Special Summon a monster(s) or activate an Effect Monster's effect.",
    operation: async (g) => {
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        kind: "summon",
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "negate",
        destroy: false,
      });
    },
  });
}, { name: "Judgment of the Pharaoh" });
