// GENERATED from 43225434.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(43225434, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 2,
    event: "attack_declared",
    description: "When an attack is declared involving a Fusion Monster you control and an opponent's monster: That monster you control gains ATK equal to the ATK of the opponent's monster, until the end of the Damage Step. You can only activate 1 \"Battle Fusion\" per turn.",
    operation: (g) => {
    },
  });
}, { name: "Battle Fusion" });
