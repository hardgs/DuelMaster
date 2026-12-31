// GENERATED from 81426505.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(81426505, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If you control 3 or more face-up \"Six Samurai\" monsters, you can activate 1 of these effects: ● Destroy all face-up monsters your opponent controls.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Destroy all face-up Spell/Trap Cards your opponent controls.", "Destroy all Set Spell/Trap Cards your opponent controls."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              kind: "spelltrap",
              faceUp: true,
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              kind: "spelltrap",
              faceUp: false,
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
}, { name: "Six Strike - Triple Impact" });
