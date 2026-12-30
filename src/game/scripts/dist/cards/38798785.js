// GENERATED from 38798785.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(38798785, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Special Summon 3 FIRE monsters (1 Beast, 1 Beast-Warrior, 1 Winged Beast), 1 each from your hand, Deck, and GY, but their effects are negated",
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
            attribute: "FIRE",
          },
          n: {
            min: 3,
            max: 3,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
        },
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "your opponent cannot activate cards or effects when you Normal or Special Summon a \"Fire King\" monster(s).",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        kind: "all",
        dur: "end_turn",
      });
    },
  });
}, { name: "Echelon of the Fire Kings" });
