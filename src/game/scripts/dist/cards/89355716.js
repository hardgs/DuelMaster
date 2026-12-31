// GENERATED from 89355716.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89355716, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "\"The Weather\" Effect Monsters in your Main Monster Zones of this card's column and its adjacent columns gain this effect.\n● You can banish this card, then target 1 monster you control (Quick Effect); Tribute that target, and if you do, Special Summon 1 \"The Weather\" monster from your hand or GY, but",
    operation: async (g) => {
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
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["grave", "hand"],
          filter: {
            names: ["the weather"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "The Weather Sunny Canvas" });
