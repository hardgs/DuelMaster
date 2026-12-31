// GENERATED from 52123534.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(52123534, (c) => {
  c.quick({
    range: ["hand"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During the Main Phase (Quick Effect): You can detach 1 material from this card; attach 1 card from your hand, GY, or banishment to this card, except the detached material.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "detach",
        n: 1,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Gains the following effects, based on the number of different Monster Types attached to it.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["2+: Cannot be destroyed by card effects.", "3+: Draw 2 cards instead of 1 for your normal draw during your Draw Phase."], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "draw",
          n: 2,
          who: "me",
        });
      }
    },
  });
}, { name: "Kumenyo, the Nine-Hued Deer" });
