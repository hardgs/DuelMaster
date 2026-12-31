// GENERATED from 88685329.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(88685329, (c) => {
  c.ignition({
    range: ["grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "if this card would be destroyed by battle, you can banish 1 Trap from your GY instead.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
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
      });
    },
  });
  c.ignition({
    range: ["grave", "banished"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can banish up to 3 Traps from your GY; apply this effect, based on the number banished.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        from: "grave",
        n: 1,
        filter: [],
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["1: Draw 1 card, then place 1 card from your hand on top of the Deck.", "2: Draw 1 card.", "3: Draw 2 cards, then discard 1 card."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "draw",
          n: 1,
          who: "me",
        });
        await kit_op(g, {
          op: "toDeck",
          sel: {
            t: "cards",
            who: "both",
            where: "field",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "top",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "draw",
          n: 1,
          who: "me",
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "draw",
          n: 2,
          who: "me",
        });
        await kit_op(g, {
          op: "discard",
          n: 1,
          filter: [],
        });
      }
    },
  });
}, { name: "Dark Eye Nightmare" });
