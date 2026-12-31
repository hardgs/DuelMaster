// GENERATED from 17841097.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(17841097, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If this card is used as a Synchro Material Monster for a Synchro Monster, during battle between that Synchro Monster and a Defense Position monster whose DEF is lower than the ATK of that Synchro Monster, inflict the difference as Battle Damage to your opponent.",
    operation: (g) => {
    },
  });
}, { name: "Needle Soldier" });
