// GENERATED from 49752795.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(49752795, (c) => {
  c.activate({
    range: ["grave"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Target 1 \"Dual Avatar\" monster in your GY; Special Summon it, then if its original Level is 4 or lower, you can Special Summon 1 \"Dual Avatar Spirit Token\" (Warrior/LIGHT/Level 2/ATK 0/DEF 0).",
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
          names: ["dual avatar"],
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "it, then if its original Level is 4 or lower, you can Special Summon 1 \"Dual Avatar Spirit",
        atk: 0,
        def: 0,
        level: 2,
        attribute: "LIGHT",
      });
    },
  });
}, { name: "Dual Avatar Return" });
