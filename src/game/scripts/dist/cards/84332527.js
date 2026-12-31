// GENERATED from 84332527.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(84332527, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "You can only use each of the following effects of \"Therion \"Bull\" Ain\" once per turn.\n● You can target 1 \"Therion\" monster or 1 Warrior monster in your GY; Special Summon this card from your hand, and if you do, equip that monster to this card.\n● You can target 1 \"Therion\" card you control and 1 car",
    operation: async (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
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
}, { name: "Therion \"Bull\" Ain" });
