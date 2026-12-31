// GENERATED from 87054946.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(87054946, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "While this card is in the Extra Monster Zone, monsters your opponent controls cannot target \"Nephthys\" monsters in the Main Monster Zones for attacks. This card gains effects based on the number of Ritual Monsters used for its Link Summon.\n● 1+: Cannot be destroyed by battle.\n● 2+: Cannot be destroy",
    operation: async (g) => {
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
        atk: 1200,
        dur: "end_turn",
      });
    },
  });
}, { name: "Nephthys, the Sacred Flame" });
