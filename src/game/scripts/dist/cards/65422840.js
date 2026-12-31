// GENERATED from 65422840.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(65422840, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can activate 1 of these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Banish 2 Zombie monsters from your GY; draw 1 card.", "Target 1 of your banished Zombie monsters; place that target on the top of your "], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "cards",
            who: "me",
            where: "grave",
            filter: {
              race: "Zombie",
              kind: "monster",
            },
            n: {
              min: 2,
              max: 2,
            },
          },
        });
        await kit_op(g, {
          op: "draw",
          n: 1,
          who: "me",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "toDeck",
          sel: {
            t: "cards",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
            where: "banished",
            who: "me",
            filter: {
              race: "Zombie",
              kind: "monster",
            },
          },
          pos: "top",
        });
      }
    },
  });
}, { name: "Shutendoji" });
