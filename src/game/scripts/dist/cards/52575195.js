// GENERATED from 52575195.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(52575195, (c) => {
  c.quick({
    range: ["hand"],
    speed: 2,
    description: "(except during the Damage Step), when your opponent targets exactly 1 LIGHT Beast-Warrior-Type monster you control (and no other cards) for an attack, or with a card effect: Banish that monster you control until your next Standby Phase, and if you do, Special Summon this card from your hand.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: async (g) => {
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
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Vivid Knight" });
