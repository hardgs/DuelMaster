// GENERATED from 71939275.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(71939275, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Equip only to a Level 5 or higher Fiend or Zombie monster. When an attack is declared involving the equipped monster and an opponent's monster: You can make that opponent's monster lose ATK equal to the equipped monster's ATK. You can activate 1 of these effects; ● Fusion Summon 1 Fusion Monster fro",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "both",
        filter: {
          race: "Zombie",
          kind: "monster",
          levelMin: 5,
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Special Summon 1 \"Doppelganger Token\" (Level 5/ATK ?/DEF 0) with the equipped mo"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "token",
          count: 1,
          name: "Doppelganger",
          atk: 0,
          def: 0,
          level: 5,
        });
      }
    },
  });
}, { name: "Spirit Illusion" });
