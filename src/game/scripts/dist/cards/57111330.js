// GENERATED from 57111330.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(57111330, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "You can only use the 1st of the following effects of \"Therion \"Duke\" Yul\" once per turn.\n● You can target 1 \"Therion\" monster or 1 Psychic monster in your GY; Special Summon this card from your hand, and if you do, equip that monster to this card.\n● While you control an Equip Card, \"Therion\" monster",
    operation: async (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 700,
        dur: "end_turn",
      });
    },
  });
}, { name: "Therion \"Duke\" Yul" });
