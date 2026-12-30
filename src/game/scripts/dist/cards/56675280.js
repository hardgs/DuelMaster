// GENERATED from 56675280.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(56675280, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Performapal\" monster from your Deck, except a Pendulum Monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            names: ["performapal"],
            exclude: "a pendulum monster",
            typeInc: "Pendulum",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Performapal Parrotrio" });
