// GENERATED from 63948258.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(63948258, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "During battle between this attacking card and a Defense Position monster whose DEF is lower than the ATK of this card, inflict the difference as Battle Damage to your opponent.",
    operation: (g) => {
    },
  });
}, { name: "Submarine Frog" });
