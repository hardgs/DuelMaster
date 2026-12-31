// GENERATED from 98024118.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op } from '../kit.js';

export default defineCard(98024118, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If you control a face-up Tuner monster, this card cannot be destroyed by battle.",
    props: ["indestructible_battle"],
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "battle_destroyed",
    mandatory: true,
    description: "When a face-up Tuner monster you control is destroyed by battle and sent to the Graveyard, inflict 500 damage to your opponent.",
    condition: (g) => {
      return (((g.event.card != null) && (g.event.card.owner === g.player)) && kit_matches({
        kind: "monster",
        isTuner: true,
        faceUp: true,
      }, g.event.card, g));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 500,
        who: "opponent",
      });
    },
  });
}, { name: "White Potan" });
