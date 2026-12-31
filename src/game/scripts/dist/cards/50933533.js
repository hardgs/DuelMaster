// GENERATED from 50933533.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(50933533, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If this card attacks, your opponent cannot activate any Spell/Trap Cards until the end of the Damage Step. This card gains the appropriate effects if you Normal Summon it by Tributing these monsters.\n● Green Gadget: If this card attacks a Defense Position monster, inflict piercing battle damage to y",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 400,
        who: "opponent",
      });
      await kit_op(g, {
        op: "damage",
        n: 600,
        who: "opponent",
      });
    },
  });
}, { name: "Ancient Gear Gadjiltron Dragon" });
