// GENERATED from 38844957.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(38844957, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "summoned",
    description: "If you control no Ritual Monsters: Banish 1 Ritual Spell from your hand or GY; this card's effect becomes that card's effect that Ritual Summons a monster when the card is activated.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "me",
          where: ["grave", "hand"],
          filter: {
            kind: "spell",
            isRitual: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Urgent Ritual Art" });
