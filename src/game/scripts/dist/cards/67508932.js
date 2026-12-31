// GENERATED from 67508932.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(67508932, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Cannot be destroyed by battle or card effects.",
    props: ["indestructible_battle"],
  });
  c.ignition({
    range: ["monster"],
    description: "At the end of the Damage Step, if this card that was Special Summoned from the Extra Deck battled: You can activate this effect; banish all monsters your opponent controls, also, for the rest of this turn, halve the battle damage your opponent takes.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Timelord Progenitor Vorpgate" });
