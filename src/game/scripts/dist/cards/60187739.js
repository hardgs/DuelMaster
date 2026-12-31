// GENERATED from 60187739.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(60187739, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If you have Normal Summoned a monster this turn, you can Special Summon this card from your hand.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can Tribute this card to destroy 1 monster your opponent controls that battled one of your monsters this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Turbo Booster" });
