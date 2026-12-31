// GENERATED from 96030710.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(96030710, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    description: "If this card is Normal or Special Summoned, and you have both an \"Emblema\" card and a \"Centur-Ion\" card in your GY: You can draw 1 card, also you cannot Special Summon \"Centur-Ion Atrii\" for the rest of this turn.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "During the Main Phase, if this card is a Continuous Trap: You can Special Summon this card.",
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
}, { name: "Centur-Ion Atrii" });
