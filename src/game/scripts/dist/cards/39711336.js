// GENERATED from 39711336.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(39711336, (c) => {
  c.ignition({
    range: ["monster"],
    description: "As long as this monster remains face-up on the field, negate the activation and effects of all Spell and Trap Cards that target this card and destroy them.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
      });
    },
  });
  c.ignition({
    range: ["grave"],
    description: "When this card is flipped face-up, you can Special Summon 1 Zombie-Type monster from your Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            race: "Zombie",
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
}, { name: "Fushioh Richie" });
