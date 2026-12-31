// GENERATED from 26357901.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(26357901, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Your LP must be lower than your opponent's to activate and to resolve this effect. Activate 1 of these effects; ● Destroy 1 monster your opponent controls with ATK less than or equal to the difference in LP.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Special Summon 1 monster from your GY with ATK less than or equal to the differe"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "grave",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "attack",
        });
      }
    },
  });
}, { name: "Imprudent Intrusion" });
