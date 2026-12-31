// GENERATED from 63049052.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(63049052, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Target 1 Rank 4 Xyz Monster you control; equip this card to that target. It gains 300 ATK for each Xyz Material attached to it.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          kind: "monster",
          isXyz: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 300,
        dur: "end_turn",
      });
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn, while this card is equipped to a monster by this effect: You can attach 1 \"Bujin\" monster from your hand to the equipped monster as an Xyz Material.",
    condition: (g) => {
      return (g.flag(g.card, "equip") != null);
    },
    operation: (g) => {
    },
  });
}, { name: "Bujin Regalia - The Jewel" });
