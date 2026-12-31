// GENERATED from 98020526.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(98020526, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If a face-up card you control leaves the field by your card effect, or to activate the effect of your card, and the card that left the field was \"Stardust Dragon\" or a Synchro Monster that mentioned it: You can apply 1 of the following effects, but you cannot apply that same effect of \"Majestic Mira",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Special Summon 1 of those monsters.", "Banish 1 monster from your opponent's field or GY.", "Any damage you take this turn is halved."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "attack",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "cards",
            who: "opponent",
            where: "grave",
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
}, { name: "Majestic Mirage" });
