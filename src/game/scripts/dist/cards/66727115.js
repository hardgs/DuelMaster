// GENERATED from 66727115.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(66727115, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Tribute 1 Beast-Warrior-Type \"Bujin\" monster, then target 1 \"Bujin\" monster with a different name in your Graveyard; Special Summon that target.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          names: ["bujin"],
          race: "Beast-Warrior",
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["bujin"],
          kind: "monster",
        },
      });
    },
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
}, { name: "Bujinfidel" });
