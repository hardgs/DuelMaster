// GENERATED from 57458399.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(57458399, (c) => {
  c.trigger({
    range: ["monster", "spell", "field", "hand"],
    speed: 1,
    event: "special_summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If a monster(s) is Special Summoned from your GY (except during the Damage Step): You can Special Summon this card from your hand.",
    condition: (g) => {
      return (true && (g.freeMonsterZones(g.player) > 0));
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
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you have a Synchro Monster with \"Warrior\", \"Synchron\", or \"Stardust\" in its original name on your field or GY: You can make this card's Level become 4 until the end of this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "level",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        value: 4,
        dur: "end_turn",
      });
    },
  });
}, { name: "Satellite Synchron" });
