// GENERATED from 27564031.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(27564031, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "While this card is face-up on the field, you can activate this effect instead of conducting a normal draw during your Draw Phase. Choose 3 \"Malefic\" cards from your Deck and have your opponent pick 1 of them at random to add to your hand. Shuffle the rest back into your Deck.",
    operation: (g) => {
    },
  });
}, { name: "Malefic World" });
