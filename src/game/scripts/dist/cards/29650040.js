// GENERATED from 29650040.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(29650040, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can activate 1 of these effects; ● Add 1 face-up \"Solfachord\" Pendulum Monster from your Extra Deck to your hand.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Increase the Pendulum Scale of 1 \"Solfachord\" card in your Pendulum Zone by its ", "If you control \"Solfachord\" Pendulum Monster Cards with at least 3 different eve"], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "opponent",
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
}, { name: "Solfachord Harmonia" });
