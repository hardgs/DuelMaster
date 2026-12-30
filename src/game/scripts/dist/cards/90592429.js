// GENERATED from 90592429.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(90592429, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can add 1 \"Vylon\" Spell Card from your Deck to your hand.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "event",
        event: ["sent_to_grave"],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            names: ["vylon"],
            exclude: "deck",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Vylon Filament" });
