// GENERATED from 44762290.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(44762290, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Opti-Camouflage Armor",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "You can only equip this card to a Level 1 monster. A monster equipped with this card can attack your opponent's Life Points directly.",
    props: ["direct_attack"],
  });
}, { name: "Opti-Camouflage Armor" });
