// GENERATED from 68073522.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(68073522, (c) => {
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "banished",
    mandatory: true,
    description: "If a card(s) is banished: Gain 500 LP for each.",
    operation: (g) => {
    },
  });
}, { name: "Soul Absorption" });
