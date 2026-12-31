// GENERATED from 45141013.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(45141013, (c) => {
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    description: "At the start of your Main Phase 1: Neither player can Normal or Special Summon Effect Monsters, until your next Draw Phase.",
    condition: (g) => {
      return (((g.phase === "main1") || (("main1" === "main1") && (g.phase === "main2"))) && g.isMyTurn);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            kind: "monster",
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
}, { name: "Heat Wave" });
