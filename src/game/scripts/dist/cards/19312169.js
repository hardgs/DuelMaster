// GENERATED from 19312169.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(19312169, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Talisman of Trap Sealing",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "While this card is face-up on the field, Trap Cards cannot be activated and the effects of face-up Trap Cards on the field are negated. When \"Sealmaster Meisei\" is removed from the field, destroy this card.",
    props: ["negate_traps"],
  });
}, { name: "Talisman of Trap Sealing" });
