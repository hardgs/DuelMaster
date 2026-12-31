// GENERATED from 8316661.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay, kit_target } from '../kit.js';

export default defineCard(8316661, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can send this card from your hand to the GY, then target 1 non-Tuner \"Fabled\" monster you control; that monster is treated as a Tuner while face-up on the field.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendSelfGrave",
      }) === false)) {
        return false;
      }
      return true;
    },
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
          names: ["fabled"],
          kind: "monster",
          nonTuner: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Fabled Miztoji" });
