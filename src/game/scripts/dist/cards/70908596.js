// GENERATED from 70908596.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(70908596, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Up to twice per turn: You can target 1 \"Constellar\" monster on the field, then activate 1 of these effects; ● Increase its Level by 1.",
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
          names: ["constellar"],
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Reduce its Level by 1."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "level",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          delta: -1,
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Constellar Kaus" });
