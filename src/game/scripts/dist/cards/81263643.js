// GENERATED from 81263643.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_self_ok } from '../kit.js';

export default defineCard(81263643, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is Normal or Special Summoned: You can discard 1 card; apply the following effect, depending on the type of card discarded.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: [],
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Monster: Add 1 Trap from your GY to your hand.", "Spell: Add 1 monster from your GY to your hand.", "Trap: Add 1 Spell from your GY to your hand."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "grave",
            filter: {
              kind: "trap",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          reveal: true,
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "grave",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          reveal: true,
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "grave",
            filter: {
              kind: "spell",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          reveal: true,
        });
      }
    },
  });
}, { name: "Mystrick Hulder" });
