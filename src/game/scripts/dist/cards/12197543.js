// GENERATED from 12197543.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(12197543, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "When your opponent draws for their normal draw in their Draw Phase: They reveal the card(s) they drew, then if any is a Spell/Trap Card, you apply 1 of these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Discard all cards they drew.", "Destroy 1 Spell/Trap Card they control."], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              kind: "spelltrap",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
    },
  });
}, { name: "Commander of Swords" });
