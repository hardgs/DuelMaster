// GENERATED from 74640994.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(74640994, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Activate 1 of these effects, also, after that, Set this card face-down instead of sending it to the GY.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Change 1 Set \"Subterror\" monster on the field to face-up Attack or Defense Posit", "Change 1 face-up \"Subterror\" monster on the field to face-down Defense Position.", "ATK/DEF of 1 \"Subterror\" monster on the field become equal to its combined origi", "This turn, activated effects of \"Subterror\" cards cannot be negated."], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "changePos",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              names: ["subterror"],
              kind: "monster",
              faceUp: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "facedown",
        });
      }
    },
  });
}, { name: "Subterror Final Battle" });
