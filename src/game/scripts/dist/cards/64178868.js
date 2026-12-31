// GENERATED from 64178868.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(64178868, (c) => {
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "battle_end",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "At the end of the Battle Phase: You can add 1 card from your GY to your hand, except \"Battle Survivor\", that was sent there during this Battle Phase while you controlled this face-up card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Battle Survivor" });
