// GENERATED from 365213.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(365213, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "When this card is activated: Place 1 Level 1 Dragon monster from your hand or Deck on top of the Deck. Neither player can return \"Stardust Dragon\", or a Synchro Monster that lists \"Stardust Dragon\" in its text, from the field to the Extra Deck. If a Synchro Monster(s) is Special Summoned (except dur",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Draw 1 card.", "Special Summon 1 Tuner from your hand."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "draw",
          n: 1,
          who: "me",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "hand",
            filter: {
              kind: "monster",
              isTuner: true,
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
}, { name: "Arrive in Light" });
