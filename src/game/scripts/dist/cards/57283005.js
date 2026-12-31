// GENERATED from 57283005.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(57283005, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Target 1 \"Harpie\" or \"Amazoness\" monster in your GY or banishment; Special Summon it, then you can apply 1 of these effects based on the number of \"Amazoness\" monsters and \"Harpie Lady\" you control.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: ["grave", "banished"],
        who: "me",
        filter: {
          names: ["harpie", "amazoness"],
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["1+: Place 1 \"Eyelluring Mirror Wall\" from your Deck face-up in your Spell & Trap", "2+: Take control of 1 monster your opponent controls.", "3+: Destroy all monsters your opponent controls."], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "control",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          who: "me",
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              kind: "monster",
            },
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
}, { name: "Harpie & Amazoness Rakshasa Formation" });
