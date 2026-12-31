// GENERATED from 93709215.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(93709215, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card can attack twice during each Battle Phase.",
    props: ["attack_twice"],
  });
  c.continuous({
    range: ["monster"],
    description: "If this card attacks a Defense Position monster, inflict piercing Battle Damage to your opponent.",
    props: ["piercing"],
  });
}, { name: "Darkness Destroyer" });
