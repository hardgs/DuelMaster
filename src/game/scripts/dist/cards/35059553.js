// GENERATED from 35059553.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(35059553, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 1,
    event: "activated",
    description: "If there is 1 or more monster(s) on the field of the controller of this card, his/her opponent cannot place a monster on the field if his/her number of monsters would exceed the number of monsters that are on the field of this card's controller. The cards that are already on the field before this ca",
    operation: (g) => {
    },
  });
}, { name: "Kaiser Colosseum" });
