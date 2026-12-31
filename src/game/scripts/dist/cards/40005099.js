// GENERATED from 40005099.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_op } from '../kit.js';

export default defineCard(40005099, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "if you control no monsters: You can send 1 card from your hand to the Graveyard, then activate 1 of these effects.",
    condition: (g) => {
      return (len(g.monsters(g.player)) === 0);
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Target 1 Zombie-Type monster with 0 DEF in your Graveyard; Special Summon it.", "Target 1 of your banished Zombie-Type monsters with 0 DEF; return it to the Grav"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "cards",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          pos: "attack",
        });
      }
    },
  });
}, { name: "Shiranui Style Synthesis" });
