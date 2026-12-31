// GENERATED from 16240772.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(16240772, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Target 1 Level 7 or higher Spellcaster monster you control; apply the following effects.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          race: "Spellcaster",
          kind: "monster",
          levelMin: 7,
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["While face-up, that monster is unaffected by other monsters' effects this turn, ", "All monsters your opponent currently controls lose ATK equal to the targeted mon"], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "setStat",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          key: "atk",
          value: 0,
        });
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
      }
    },
  });
}, { name: "Sinful Spoils of Doom - Rciela" });
