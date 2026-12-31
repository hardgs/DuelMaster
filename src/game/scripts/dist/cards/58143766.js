// GENERATED from 58143766.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(58143766, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of these effects (but you can only use each effect of \"Volcanic Emission\" once per turn); ● Take 1 \"Volcanic\" monster from your Deck, and either add it to your hand or Special Summon it, ignoring its Summoning conditions, but return it to the hand during the End Phase.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Target 1 Pyro monster on the field; inflict damage to your opponent equal to tha"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "damagePer",
          who: "opponent",
          sel: {
            t: "event",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          stat: "atk",
          mult: 1,
        });
      }
    },
  });
}, { name: "Volcanic Emission" });
