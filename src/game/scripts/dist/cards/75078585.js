// GENERATED from 75078585.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op } from '../kit.js';

export default defineCard(75078585, (c) => {
  c.trigger({
    range: ["grave"],
    speed: 2,
    event: "battle_destroyed",
    description: "If a monster you control is destroyed by battle or card effect and sent to the GY: You can Special Summon 1 \"Sonic Chick\" from your hand, Deck or GY.",
    condition: (g) => {
      return (((g.event.card != null) && (g.event.card.owner === g.player)) && kit_matches({
        kind: "monster",
      }, g.event.card, g));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["sonic chick"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Scramble Egg" });
