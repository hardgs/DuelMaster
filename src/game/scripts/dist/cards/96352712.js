// GENERATED from 96352712.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(96352712, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "At the start of the Damage Step, if 2 monsters battle: Activate 1 of these effects; ● Change the attacking monster to Defense Position.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Return the attack target monster to the hand.", "Destroy both battling monsters."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "toHand",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              kind: "monster",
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
}, { name: "Overexaggeration" });
