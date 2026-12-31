// GENERATED from 85101228.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(85101228, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Morphtronic Bind",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "While you control a face-up \"Morphtronic\" monster, all Level 4 or higher monsters your opponent controls cannot attack or change their battle positions.",
    props: ["cannot_attack"],
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && t.isMonster());
    },
  });
}, { name: "Morphtronic Bind" });
