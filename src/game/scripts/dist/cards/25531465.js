// GENERATED from 25531465.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(25531465, (c) => {
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "sent_to_grave",
    description: "If this card is sent to the Graveyard for the Synchro Summon of a Spellcaster-Type Synchro Monster, you can return 1 Spell Card from your Graveyard to the top of your Deck.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "spelltrap",
          filter: {
            kind: "spell",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "top",
      });
    },
  });
}, { name: "Magicat" });
