// GENERATED from 50913601.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';

export default defineCard(50913601, (c) => {
  c.activate({
    description: "Activate as a Field Spell.",
  });
  c.continuous({
    range: ["field"],
    stat: {
      atk: 200,
      def: 200,
    },
    description: "All Dragon, Winged Beast and Thunder monsters gain 200 ATK/DEF.",
    appliesTo: (g, t) => {
      let $0;
      return (T($0 = ((t.location === "monster") && t.faceUp)) ? (((t.race === "Dragon") || (t.race === "Winged Beast")) || (t.race === "Thunder")) : $0);
    },
  });
}, { name: "Mountain" });
