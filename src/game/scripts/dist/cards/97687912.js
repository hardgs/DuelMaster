// GENERATED from 97687912.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(97687912, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 1,
    event: "attack_declared",
    description: "If the equipped monster attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    operation: (g) => {
    },
  });
}, { name: "Fairy Meteor Crush" });
