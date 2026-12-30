// GENERATED from 70417076.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(70417076, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can Special Summon this card from your hand, but while it is face-up in the Monster Zone, you cannot Special Summon, except \"Performage\" monsters.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "control",
        who: "opponent",
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
          names: ["performage"],
        },
        n: {
          min: 1,
          max: 1,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Performage Wind Drainer" });
