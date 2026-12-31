// GENERATED from 73192600.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(73192600, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "attack_declared",
    description: "When an attack is declared involving 2 Link Monsters: Shuffle all monsters on the field and in the GYs into the Decks. For the rest of this turn after this card resolves, neither player can Link Summon.",
    operation: (g) => {
    },
  });
}, { name: "World Legacy Cliffhanger" });
