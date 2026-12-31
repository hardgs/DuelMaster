// GENERATED from 60800381.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(60800381, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "synchro_summoned",
    mandatory: true,
    description: "If this card is Synchro Summoned: It gains ATK equal to the total ATK of all Level 2 or lower monsters you currently control.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "statPer",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        source: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            kind: "monster",
            levelMax: 2,
          },
        },
        key: "atk",
        dur: "end_turn",
      });
    },
  });
}, { name: "Junk Warrior" });
