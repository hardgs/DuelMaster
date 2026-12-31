// GENERATED from 86310763.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(86310763, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "During the Main Phase: You can activate 1 of these effects; ● Shuffle 1 LIGHT Ritual Monster (Warrior or Dragon) or 1 Ritual Spell from your hand or GY into the Deck, and if you do, add to your hand, or Special Summon, 1 \"Voiceless Voice\" monster from your Deck.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Target cards your opponent controls, up to the number of LIGHT Ritual Monsters ("], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "both",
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
}, { name: "Radiance of the Voiceless Voice" });
