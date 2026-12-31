// GENERATED from 11429811.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(11429811, (c) => {
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 2,
    event: "summoned",
    mandatory: true,
    description: "When a monster(s) is Summoned: This turn, that face-up monster(s) cannot attack, its effects are negated, also it cannot be used as material for a Fusion, Synchro, Xyz, or Link Summon.",
    operation: (g) => {
    },
  });
}, { name: "Warning Point" });
