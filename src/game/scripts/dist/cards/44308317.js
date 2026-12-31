// GENERATED from 44308317.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(44308317, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If you control an \"Ice Barrier\" monster: You can Special Summon this card from your hand.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
  c.ignition({
    range: ["grave"],
    description: "If you control an \"Ice Barrier\" monster: You can banish this card from your GY; Special Summon 1 \"Ice Barrier Token\" (Aqua/WATER/Level 1/ATK 0/DEF 0).",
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
        name: "Ice Barrier",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "WATER",
      });
    },
  });
}, { name: "Speaker for the Ice Barriers" });
