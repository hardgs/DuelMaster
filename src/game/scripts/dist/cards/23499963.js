// GENERATED from 23499963.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(23499963, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Add 1 \"Great Sand Sea - Gold Golgonda\" from your Deck to your hand. If \"Great Sand Sea - Gold Golgonda\" is in your Field Zone, you can apply this effect instead.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Add 1 \"Springans\" monster from your Deck to your hand, and if you do, send 1 \"Sp"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["springans"],
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          reveal: true,
        });
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "cards",
            who: "me",
            where: "deck",
            filter: {
              names: ["springans"],
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
    },
  });
}, { name: "Springans Watch" });
