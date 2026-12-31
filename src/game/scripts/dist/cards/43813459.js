// GENERATED from 43813459.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(43813459, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "attack_declared",
    description: "When a face-up LIGHT Dragon-Type monster you control is targeted for an attack: The attack target gains ATK equal to the attacking monster's ATK, until the end of the Damage Step.",
    operation: (g) => {
    },
  });
}, { name: "Photon Current" });
