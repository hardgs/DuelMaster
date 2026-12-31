// GENERATED from 65472618.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(65472618, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If this card in its owner's Monster Zone is destroyed by your opponent's attack or card effect: You can add 1 Warrior or Spellcaster-Type monster with 2000 or less ATK from your Deck to your hand, except \"Dragodies, the Empowered Warrior\", during the End Phase of this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            race: "Spellcaster",
            kind: "monster",
            atkMax: 2000,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Dragodies, the Empowered Warrior" });
