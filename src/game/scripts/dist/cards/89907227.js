// GENERATED from 89907227.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89907227, (c) => {
  c.ignition({
    range: ["monster"],
    description: "During your turn, when this card is Synchro Summoned: You can Special Summon 1 \"Divine Dragon Token\" (Fish/WATER/Level 10/ATK 3300/DEF 3000) in Defense Position.",
    condition: (g) => {
      return g.isMyTurn;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Divine Dragon",
        atk: 0,
        def: 0,
        level: 10,
        attribute: "WATER",
        pos: "defense",
      });
    },
  });
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "Once per opponent's turn, while you control no Tokens (Quick Effect): You can Special Summon 1 \"Divine Dragon Token\".",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Divine Dragon",
        atk: 0,
        def: 0,
        level: 1,
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "If this card you control is destroyed by an opponent's card effect and sent to your GY, while you control a \"Divine Dragon Token\": You can Special Summon this card in Defense position.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "defense",
        });
      }
    },
  });
}, { name: "White Aura Bihamut" });
