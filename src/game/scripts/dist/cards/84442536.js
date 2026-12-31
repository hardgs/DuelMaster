// GENERATED from 84442536.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(84442536, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    description: "When a Spell/Trap Card, or monster effect, that targets exactly 1 \"Graydle\" monster you control (and no other cards) is activated: Activate 1 of these effects; ● The activated effect becomes \"Destroy that monster\".",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Negate the activation, and if you do, destroy that card."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "negate",
          destroy: true,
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
}, { name: "Graydle Combat" });
