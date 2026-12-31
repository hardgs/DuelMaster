// GENERATED from 26509612.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(26509612, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "attack_declared",
    description: "During your opponent's Battle Phase, if you control \"Elemental HERO Terra Firma\": This turn, all Level 4 or lower monsters your opponent controls that can attack a face-up \"Elemental HERO Terra Firma\" you control must attack it, and cannot otherwise attack.",
    operation: (g) => {
    },
  });
}, { name: "Terra Firma Gravity" });
