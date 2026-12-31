// GENERATED from 32617464.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(32617464, (c) => {
  c.ignition({
    range: ["monster"],
    description: "This card gains these effects based on the number of monsters co-linked to this card.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["1+: If a monster co-linked to this card battles your opponent's monster, any bat", "2+: Once per turn: You can target 1 card on the field; banish it.", "3: Once per turn, when a card or effect is activated (Quick Effect): You can neg"], "Choose an effect");
      if ((opt === 2)) {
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
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "negate",
        });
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
      }
    },
  });
}, { name: "Tri-Gate Wizard" });
