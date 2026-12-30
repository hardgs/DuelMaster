// GENERATED from 100465009.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(100465009, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Special Summon 1 \"Infernity\" monster with 0 DEF from your hand or GY, also you cannot Special Summon from the Extra Deck for the rest of this turn, except Synchro Monsters.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "shared",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            names: ["infernity"],
            exclude: "synchro monsters",
            isSynchro: true,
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
}, { name: "Infernity Shield Bearer" });
