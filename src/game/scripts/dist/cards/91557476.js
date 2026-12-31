// GENERATED from 91557476.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(91557476, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If a \"Sunavalon\" Link Monster you control leaves the field by card effect: Destroy this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    description: "If this card is Special Summoned: You can target 1 \"Sunavalon\" Link Monster on the field; this card gains ATK equal to that monster's Link Rating x 800.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "both",
        filter: {
          names: ["sunavalon"],
          kind: "monster",
          isLink: true,
        },
      });
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["monster"],
    description: "When this card destroys an opponent's monster by battle and sends it to the GY: You can Special Summon that monster to your zone a Link Monster points to, but negate its effects.",
    operation: async (g) => {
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
}, { name: "Sunvine Thrasher" });
