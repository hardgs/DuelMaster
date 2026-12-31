// GENERATED from 90711610.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(90711610, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Add 1 \"Goblin\" monster from your Deck to your hand, then you can apply the following effect.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Detach 1 Xyz Material from a monster on either field, and if you do, Special Sum"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "hand",
            filter: {
              names: ["goblin"],
              kind: "monster",
              levelMax: 4,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "attack",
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
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "grave",
            filter: {
              names: ["goblin"],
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
    },
  });
}, { name: "Goblin Biker Grand Entrance" });
