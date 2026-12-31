// GENERATED from 30271097.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(30271097, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "(This card is always treated as a \"Branded\" and \"Dogmatika\" card.)\nActivate 1 of these effects; ● Send 1 monster that mentions \"Fallen of Albaz\" from your Extra Deck to the GY, then target 1 face-up card on the field; destroy it.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["If you have an \"Ecclesia\" monster in your field or GY: Target 1 monster in eithe"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          pos: "attack",
        });
      }
    },
  });
}, { name: "The Fallen & The Virtuous" });
