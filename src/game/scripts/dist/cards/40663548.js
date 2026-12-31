// GENERATED from 40663548.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(40663548, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "While your LP are higher than your opponent's, you take no battle damage from attacks involving your Plant monsters. You can only use each of the following effects of \"Aromage Marjoram\" once per turn.\n● When a Plant monster you control is destroyed by battle: You can Special Summon this card from yo",
    operation: async (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Aromage Marjoram" });
