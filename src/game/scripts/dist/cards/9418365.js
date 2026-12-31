// GENERATED from 9418365.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(9418365, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If this card, which was Summoned this way, is destroyed by your opponent's card (by battle or card effect), and sent from your side of the field to your Graveyard, and both players have a hand: You can discard 1 card, then your opponent discards 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discardRandom",
        who: "opponent",
        n: 1,
      });
    },
  });
}, { name: "Bujin Hirume" });
