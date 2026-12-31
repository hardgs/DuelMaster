// GENERATED from 97232518.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(97232518, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Abyss Stungray",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Special Summon this card as an Effect Monster (Thunder-Type/LIGHT/Level 5/ATK 1900/DEF 0). (This card is also still a Trap Card.) If Summoned this way, this card cannot be destroyed by battle.",
    props: ["indestructible_battle"],
  });
}, { name: "Abyss Stungray" });
