// GENERATED from 28643791.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(28643791, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Target 1 \"Aesir\" monster you control; until the end of this turn, its effects are negated, also that face-up monster is unaffected by the effects of other Spells/Traps.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          names: ["aesir"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "March Towards Ragnarok" });
