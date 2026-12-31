// GENERATED from 88733579.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(88733579, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_end",
    description: "When this card inflicts Battle Damage to your opponent's Life Points, you can select 1 \"Parasite Paracide\" card from your Deck, shuffle the Deck, and place \"Parasite Paracide\" on top of the Deck.",
    condition: (g) => {
      return ((g.event.attacker != null) && (g.event.attacker.uid === g.card.uid));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            names: ["parasite paracide"],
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
}, { name: "Drill Bug" });
