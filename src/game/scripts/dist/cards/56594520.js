// GENERATED from 56594520.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';

export default defineCard(56594520, (c) => {
  c.activate({
    description: "Activate as a Field Spell.",
  });
  c.continuous({
    range: ["field"],
    stat: {
      atk: 500,
      def: -400,
    },
    description: "All EARTH monsters gain 500 ATK and lose 400 DEF.",
    appliesTo: (g, t) => {
      let $0;
      return (T($0 = ((t.location === "monster") && t.faceUp)) ? (t.attribute === "EARTH") : $0);
    },
  });
}, { name: "Gaia Power" });
