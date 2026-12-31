// GENERATED from 90502999.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(90502999, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Select 2 Main Monster Zones on the field. Neither player can use the selected zones. You cannot select a zone that is occupied by a Monster Card.",
    operation: (g) => {
    },
  });
}, { name: "Ground Collapse" });
