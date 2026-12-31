// GENERATED from 89405199.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(89405199, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Each time a player draws cards because of a card effect, they take 500 damage during the End Phase for each card drawn by the card effect.",
    operation: (g) => {
    },
  });
}, { name: "Greed" });
