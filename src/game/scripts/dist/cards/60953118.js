// GENERATED from 60953118.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay, kit_self_ok } from '../kit.js';

export default defineCard(60953118, (c) => {
  c.ignition({
    range: ["hand"],
    description: "During damage calculation, in either player's turn: You can discard this card; you take no Battle Damage from that battle.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discardSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    mandatory: true,
    description: "When this card is Summoned: Toss a coin and apply this effect.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
}, { name: "Arcana Force XIV - Temperance" });
