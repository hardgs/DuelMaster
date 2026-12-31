// GENERATED from 52128900.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(52128900, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Select 2 face-up monsters you control (1 Synchro Monster and 1 non-Synchro monster). Until the End Phase of this turn, reduce the ATK of the Synchro Monster to 0, and the other monster gains ATK equal to the Synchro Monster's original ATK.",
    operation: (g) => {
    },
  });
}, { name: "Synchro Gift" });
