// GENERATED from 24882256.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(24882256, (c) => {
  c.ignition({
    range: ["monster"],
    description: "and if you do, your opponent takes no battle damage from that battle.",
    operation: async (g) => {
      await kit_op(g, {
        op: "noBattleDamage",
        who: "opponent",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can destroy 1 monster your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            where: "field",
            who: "opponent",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.ignition({
    range: ["grave"],
    description: "You can Special Summon this card from your GY.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Fire Phoenix @Ignister" });
