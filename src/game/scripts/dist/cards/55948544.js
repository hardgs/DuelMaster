// GENERATED from 55948544.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(55948544, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Pay half of your Life Points. Select and activate an appropriate effect which can be applied: ● If \"Yu-Jo Friendship\" is in your Graveyard, until the end of this turn: your opponent cannot Normal Summon, Set, Flip Summon, or Special Summon a monster(s) or activate an Effect Monster's effect.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["If \"Unity\" is in your Graveyard, until the end of this turn: negate the effects "], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "addProp",
          sel: {
            t: "cards",
            who: "both",
            where: "spelltrap",
            filter: {
              kind: "spelltrap",
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          prop: "negated_effects",
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Judgment of the Pharaoh" });
