// GENERATED from 5494820.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(5494820, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can only equip this card to \"Gradius\". Increase the ATK of \"Gradius\" by 300 points. When the equipped \"Gradius\" attacks with an ATK that is higher than the DEF of a Defense Position monster, inflict the difference as Battle Damage to your opponent's Life Points.",
    operation: (g) => {
    },
  });
}, { name: "Cyclon Laser" });
