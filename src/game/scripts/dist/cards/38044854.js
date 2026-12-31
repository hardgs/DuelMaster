// GENERATED from 38044854.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(38044854, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During the Main Phase or your opponent's Battle Phase: Target 2 or more \"Raidraptor\" Xyz Monsters you control and/or in your GY, including a monster on the field; if at least 2 remain face-up at resolution, Special Summon 1 \"Raidraptor\" Xyz Monster from your Extra Deck with a Rank equal to their com",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "both",
        filter: {
          names: ["raidraptor"],
          kind: "monster",
          isXyz: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["extra", "deck"],
          filter: {
            names: ["raidraptor"],
            kind: "monster",
            isXyz: true,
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
}, { name: "Rise Rank-Up-Magic Raidraptor's Force" });
