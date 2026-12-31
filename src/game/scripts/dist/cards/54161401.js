// GENERATED from 54161401.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(54161401, (c) => {
  c.quick({
    range: ["monster", "hand"],
    speed: 3,
    description: "When a Trap Card is activated, you can send the top card of your Deck to the Graveyard to Special Summon this card from your hand.",
    condition: (g) => {
      return ((g.chainLink != null) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Naturia Rock" });
