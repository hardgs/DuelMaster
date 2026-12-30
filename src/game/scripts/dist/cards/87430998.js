// GENERATED from 87430998.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';

export default defineCard(87430998, (c) => {
  c.activate({
    description: "Activate as a Field Spell.",
  });
  c.continuous({
    range: ["field"],
    stat: {
      atk: 200,
      def: 200,
    },
    description: "All Insect, Beast, Plant and Beast-Warrior monsters gain 200 ATK/DEF.",
    appliesTo: (g, t) => {
      let $0;
      return (T($0 = ((t.location === "monster") && t.faceUp)) ? ((((t.race === "Insect") || (t.race === "Beast")) || (t.race === "Plant")) || (t.race === "Beast-Warrior")) : $0);
    },
  });
}, { name: "Forest" });
