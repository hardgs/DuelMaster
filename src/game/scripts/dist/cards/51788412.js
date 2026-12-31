// GENERATED from 51788412.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(51788412, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Unaffected by Spell/Trap effects.",
    props: ["indestructible_effect"],
  });
  c.continuous({
    range: ["monster"],
    description: "If this card attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    props: ["piercing"],
  });
}, { name: "Chaos Ancient Gear Giant" });
