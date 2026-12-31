// GENERATED from 86321248.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(86321248, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "This card gains the appropriate effects if you Normal Summon it by Tributing these monsters.\n● Green Gadget: This card gains 300 ATK.\n● Red Gadget: If this card inflicts battle damage to your opponent by a direct attack: Inflict 500 damage to your opponent.\n● Yellow Gadget: If this card destroys an ",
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
        atk: 300,
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
      await kit_op(g, {
        op: "damage",
        n: 700,
        who: "opponent",
      });
    },
  });
}, { name: "Ancient Gear Gadjiltron Chimera" });
