// GENERATED from 94503794.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(94503794, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Gains 700 ATK for each material attached to it. Once per Chain, when a Normal or Quick-Play Spell Card is activated (Quick Effect): You can attach that card on the field to this face-up card, and if you do, this card is unaffected by that activated card. During the End Phase: You can Set 1 Spell Car",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "event",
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
}, { name: "Kerzebs, the Gaoled Glutton" });
