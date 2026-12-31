// GENERATED from 16734927.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_op } from '../kit.js';

export default defineCard(16734927, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of these effects; ● If you control no monsters: Add 1 Level 6 Zombie monster or 1 \"Call of the Forgotten\" from your Deck to your hand.",
    condition: (g) => {
      return (len(g.monsters(g.player)) === 0);
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Zombie monsters you control gain 400 ATK, then you can draw cards equal to the n"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "stat",
          sel: {
            t: "cards",
            who: "me",
            where: "monster",
            filter: {
              race: "Zombie",
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          atk: 400,
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Ectoplasmic Fortification" });
