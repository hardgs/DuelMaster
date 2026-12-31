// GENERATED from 79418153.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(79418153, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "Once per turn, when your monster declares an attack on your opponent's Defense Position monster: You can activate this effect; during that battle, if that monster attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    operation: (g) => {
    },
  });
}, { name: "Lancer Archfiend" });
