// GENERATED from 43845801.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_target } from '../kit.js';

export default defineCard(43845801, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Target 1 Fusion Summoned \"Blue-Eyes Ultimate Dragon\" you control; this turn, it can make a second and third attack during each Battle Phase, also when it attacks, your opponent's cards and effects cannot be activated until the end of the Damage Step.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "me",
        filter: {
          names: ["blue-eyes ultimate dragon"],
          race: "Dragon",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Neutron Blast" });
