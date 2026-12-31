// GENERATED from 72258771.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(72258771, (c) => {
  c.trigger({
    range: ["monster", "hand"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    description: "During each of your End Phases, destroy this card unless you send 1 \"Iron Core of Koa'ki Meiru\" from your hand to the Graveyard.",
    condition: (g) => {
      return ((g.phase === "end") && g.isMyTurn);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can Tribute Summon this monster by Tributing 1 \"Koa'ki Meiru\" monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            names: ["koa'ki meiru"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Koa'ki Meiru Valafar" });
