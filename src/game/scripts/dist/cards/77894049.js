// GENERATED from 77894049.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(77894049, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Gains the following effects, based on the Attributes of its attached materials.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["DARK: All monsters your opponent controls lose 800 ATK.", "FIRE: \"Vanquish Soul\" monsters you control gain 1000 ATK.", "EARTH: You can detach 1 material from this card; destroy 1 card your opponent co"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "stat",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              attribute: "DARK",
              kind: "monster",
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          atk: -800,
          dur: "end_turn",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "stat",
          sel: {
            t: "cards",
            who: "me",
            where: "monster",
            filter: {
              names: ["vanquish soul"],
              attribute: "FIRE",
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          atk: 1000,
          dur: "end_turn",
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
    },
  });
}, { name: "Vanquish Soul Rocks" });
