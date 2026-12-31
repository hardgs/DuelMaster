// GENERATED from 59380081.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(59380081, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Monsters your opponent controls cannot attack the turn they are Summoned.",
    props: ["cannot_attack"],
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && t.isMonster());
    },
  });
}, { name: "Big-Tusked Mammoth" });
