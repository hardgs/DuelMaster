// GENERATED from 87778106.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(87778106, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "This card can be used to Ritual Summon any \"Nouvelles\" Ritual Monster. You must also Tribute monsters from your hand or field whose total Levels equal or exceed the Level of the Ritual Monster you Ritual Summon. Then, if you Ritual Summoned \"Buerillabaisse de Nouvelles\", you can apply the following ",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Add 1 \"Recipe\" Ritual Spell from your Deck or GY to your hand, except \"Recette d"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: ["deck", "grave"],
            filter: {
              names: ["recipe"],
              kind: "spell",
              isRitual: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          reveal: true,
        });
      }
    },
  });
}, { name: "Recette de Poisson (Fish Recipe)" });
