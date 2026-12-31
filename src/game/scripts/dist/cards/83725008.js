// GENERATED from 83725008.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(83725008, (c) => {
  c.ignition({
    range: ["monster"],
    description: "During the End Phase, if a card(s) was sent from your Deck to the Graveyard by the effect of a \"Lightsworn\" card this turn: Inflict 500 damage to your opponent, and if you do, gain 500 LP.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "Jenis, Lightsworn Mender" });
