// GENERATED from 27870337.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(27870337, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of these effects; ● Place 1 \"Solfachord\" Pendulum Monster from your Deck in your Pendulum Zone.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Add 1 \"Solfachord\" Pendulum Monster from your hand to your Extra Deck face-up, t", "Add 2 cards, 1 odd and 1 even Pendulum Scale, from your Pendulum Zones to the Ex"], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "draw",
          n: 2,
          who: "me",
        });
      }
    },
  });
}, { name: "Solfachord Elegance" });
