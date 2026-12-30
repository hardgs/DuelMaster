// GENERATED from 59197169.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';

export default defineCard(59197169, (c) => {
  c.activate({
    description: "Activate as a Field Spell.",
  });
  c.continuous({
    range: ["field"],
    stat: {
      atk: 200,
      def: 200,
    },
    description: "All Fiend and Spellcaster monsters gain 200 ATK/DEF.",
    appliesTo: (g, t) => {
      let $0;
      return (T($0 = ((t.location === "monster") && t.faceUp)) ? ((t.race === "Fiend") || (t.race === "Spellcaster")) : $0);
    },
  });
  c.continuous({
    range: ["field"],
    stat: {
      atk: -200,
      def: -200,
    },
    description: "All Fairy monsters lose 200 ATK/DEF.",
    appliesTo: (g, t) => {
      let $0;
      return (T($0 = ((t.location === "monster") && t.faceUp)) ? (t.race === "Fairy") : $0);
    },
  });
}, { name: "Yami" });
