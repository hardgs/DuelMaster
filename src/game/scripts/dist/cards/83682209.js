// GENERATED from 83682209.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(83682209, (c) => {
  c.ignition({
    range: ["grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If a face-up WATER monster(s) you control, except \"Piwraithe the Ghost Pirate\", is destroyed by battle or card effect, while this card is in your GY: You can Special Summon this card (but banish it when it leaves the field), and if you do, it gains 100 ATK for each WATER monster in your GY, until th",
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
        op: "stat",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 100,
        dur: "end_turn",
      });
    },
  });
}, { name: "Piwraithe the Ghost Pirate" });
