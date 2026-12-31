// GENERATED from 88616795.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(88616795, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Target 1 Spellcaster monster on the field, then activate 1 of these effects; ● That face-up monster is unaffected by other Spell effects this turn.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "both",
        filter: {
          race: "Spellcaster",
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Spellbook of Wisdom" });
