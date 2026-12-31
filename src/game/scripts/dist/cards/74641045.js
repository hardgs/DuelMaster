// GENERATED from 74641045.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(74641045, (c) => {
  c.continuous({
    range: ["monster"],
    description: "While you have no monsters in your Graveyard, this card gains 800 ATK and DEF.",
    stat: {
      atk: 800,
      def: 800,
    },
  });
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "battle_end",
    description: "After damage calculation, when this card battles an opponent's monster: You can target 1 card your opponent controls; destroy that target.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "opponent",
        filter: [],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Madolche Puddingcess" });
