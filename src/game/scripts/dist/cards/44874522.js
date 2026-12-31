// GENERATED from 44874522.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(44874522, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If this card that was Tribute Summoned by Tributing an \"Ancient Gear\" monster attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    props: ["piercing"],
  });
  c.ignition({
    range: ["monster"],
    description: "At the end of the Damage Step, if this card attacked: You can destroy 1 Spell/Trap Card on the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "spelltrap",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Ancient Gear Reactor Dragon" });
