// GENERATED from 41114306.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(41114306, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_destroyed",
    description: "When this card destroys a monster by battle: You can target up to 2 \"Vijam the Cubic Seed\" in your Graveyard; send this card to the Graveyard, and if you do, Special Summon them, then you can add 1 \"Blade Garoodia the Cubic Beast\" from your Deck to your hand.",
    condition: (g) => {
      return kit_self_ok(g, "by");
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 2,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["vijam the cubic seed"],
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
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
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["blade garoodia the cubic beast"],
            race: "Beast",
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
}, { name: "Dark Garnex the Cubic Beast" });
