// GENERATED from 31305911.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { typeOf } from '../../../scripting/lua-rt.js';

export default defineCard(31305911, (c) => {
  c.continuous({
    range: ["monster"],
    props: ["indestructible_battle"],
  });
  c.trigger({
    event: "flipped",
    range: ["monster"],
    mandatory: true,
    description: "If attacked while face-down and flipped: inflict 1000 damage to the attacker's controller.",
    condition: (g) => {
      return ((g.event.card === g.card) && (typeOf(g.event.by) === "table"));
    },
    operation: (g) => {
      g.damage(g.event.by.controller, 1000);
    },
  });
}, { name: "Marshmallon" });
