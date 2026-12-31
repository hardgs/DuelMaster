// GENERATED from 9780364.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(9780364, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "If a face-up \"Gladiator Beast\" monster is on the field, activate 1 of these effects: ● Select 1 face-up monster your opponent controls, and change its battle position.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Select 1 face-up \"Gladiator Beast\" monster your opponent controls, and take cont"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "control",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          who: "me",
        });
      }
    },
  });
}, { name: "Gladiator Taming" });
