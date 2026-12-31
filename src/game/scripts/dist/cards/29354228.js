// GENERATED from 29354228.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(29354228, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of these effects; ● Special Summon 1 \"Dogmatika\" monster or \"Fallen of Albaz\" from your hand.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Add to your hand or Special Summon 1 \"Dogmatika\" monster or \"Fallen of Albaz\" fr"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "grave",
            filter: {
              names: ["dogmatika", "fallen of albaz"],
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "attack",
        });
      }
    },
  });
}, { name: "Dogmatika Encounter" });
