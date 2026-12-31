// GENERATED from 16825874.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(16825874, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "When using this card as a Synchro Material Monster, the other Synchro Material Monster is 1 monster in your hand. The Synchro Monster that used this card as a Synchro Material Monster cannot activate its effect, its effect(s) is negated, and it is removed from play when removed from the field.",
    operation: (g) => {
    },
  });
}, { name: "Eccentric Boy" });
