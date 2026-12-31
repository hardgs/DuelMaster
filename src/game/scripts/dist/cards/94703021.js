// GENERATED from 94703021.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_self_ok } from '../kit.js';

export default defineCard(94703021, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is Normal or Special Summoned and you control no Link Monsters: You can Special Summon 1 \"Congester Token\" (Cyberse/DARK/Level 1/ATK 0/DEF 0).",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Congester",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "DARK",
      });
    },
  });
  c.quick({
    range: ["grave"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per Battle Step, if a Link Monster you control is attacked (Quick Effect): You can banish this card from your GY and that Link Monster; Special Summon \"Congester Tokens\", up to the number of Link Monsters your opponent controls.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Congester Tokens",
        atk: 0,
        def: 0,
        level: 1,
      });
    },
  });
}, { name: "Cluster Congester" });
