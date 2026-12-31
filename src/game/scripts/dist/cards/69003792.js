// GENERATED from 69003792.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(69003792, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Megalith Unformed",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Activate 1 of these effects; ● All monsters your opponent controls lose 500 ATK for each Ritual Monster on the field, until the end of this turn.",
    stat: {
      atk: -500,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && t.isMonster());
    },
  });
}, { name: "Megalith Unformed" });
