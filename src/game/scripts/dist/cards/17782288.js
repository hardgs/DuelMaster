// GENERATED from 17782288.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(17782288, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can discard 1 Spell/Trap; Special Summon 1 Level 2 \"Angelechy\" monster from your Extra Deck, and if you do, place 1 \"Angelechy\" monster from your Extra Deck to your Spell & Trap Zone as a face-up Continuous Spell. If a face-up \"Angelechy\" Monster Card(s) you control is destroyed b",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["extra", "deck"],
          filter: {
            names: ["angelechy"],
            kind: "monster",
            level: 2,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "me",
          where: "spelltrap",
          filter: {
            names: ["angelechy"],
            kind: "spelltrap",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "shuffle",
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Angelechy Problem" });
