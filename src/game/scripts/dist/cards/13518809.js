// GENERATED from 13518809.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op } from '../kit.js';

export default defineCard(13518809, (c) => {
  c.continuous({
    range: ["monster"],
    description: "While this Ritual Summoned card is on the field, Ritual Monsters you control cannot be destroyed by card effects.",
    props: ["indestructible_effect"],
    appliesTo: (g, t) => {
      return kit_matches({
        kind: "monster",
      }, t, g);
    },
  });
  c.ignition({
    range: ["monster"],
    description: "If this card destroys an opponent's monster by battle: You can inflict damage to your opponent equal to that destroyed monster's original ATK.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damagePer",
        who: "opponent",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        stat: "atk",
        mult: 1,
      });
    },
  });
}, { name: "Ruin, Supreme Queen of Oblivion" });
