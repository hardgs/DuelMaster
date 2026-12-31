// GENERATED from 80088625.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(80088625, (c) => {
  c.ignition({
    range: ["monster"],
    description: "This card gains these effects based on the number of monsters co-linked to this card.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["1+: When this card declares an attack on an opponent's monster: You can activate", "2: After damage calculation, if this card battled an opponent's monster: You can"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "addProp",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          prop: "attack_twice",
          dur: "end_turn",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
    },
  });
}, { name: "Binary Blader" });
