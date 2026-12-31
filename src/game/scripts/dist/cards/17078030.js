// GENERATED from 17078030.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';

export default defineCard(17078030, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Wall of Revealing Light",
    operation: (g) => {
    },
  });
  c.continuous({
    range: ["spell", "field"],
    description: "Activate by paying any multiple of 1000 Life Points. Monsters your opponent controls cannot attack if their ATK is less than or equal to the amount you paid.",
    props: ["cannot_attack"],
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && t.isMonster());
    },
  });
}, { name: "Wall of Revealing Light" });
