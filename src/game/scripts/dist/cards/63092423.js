// GENERATED from 63092423.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(63092423, (c) => {
  c.ignition({
    range: ["hand"],
    description: "When you Link Summon: You can Special Summon this card from your hand, and if you do, place 2 counters on it.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: async (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
      await kit_op(g, {
        op: "counter",
        mode: "add",
        kind: "counter",
        n: 2,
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
}, { name: "Linkbelt Wall Dragon" });
