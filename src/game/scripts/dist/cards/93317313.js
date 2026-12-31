// GENERATED from 93317313.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(93317313, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can activate 1 of these effects; ● Target 1 \"D/D\" card in your Pendulum Zone; Special Summon it.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Banish 1 \"D/D\" monster from your GY; if your \"D/D/D\" monster attacks this turn, "], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "cards",
            who: "me",
            where: "grave",
            filter: {
              names: ["d/d"],
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
        await kit_op(g, {
          op: "lock",
          who: "opponent",
          dur: "end_turn",
        });
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
    },
  });
}, { name: "D/D Defense Soldier" });
