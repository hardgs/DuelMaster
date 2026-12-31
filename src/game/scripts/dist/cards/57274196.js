// GENERATED from 57274196.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(57274196, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "You cannot Summon the turn you activate this card. Activate at the end of the Damage Step, if a Spellcaster-Type monster you control attacked and destroyed an opponent's monster by battle. That monster can attack again (immediately).",
    operation: (g) => {
    },
  });
}, { name: "Enlightenment" });
