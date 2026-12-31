// GENERATED from 95209656.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(95209656, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Your opponent cannot target this card with Spell/Trap Cards or effects.",
    props: ["cannot_be_targeted"],
  });
  c.ignition({
    range: ["monster"],
    description: "If the total Levels of monsters used for this card's Ritual Summon were 2 or less: You can destroy all Spells and Traps your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: [],
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
  c.ignition({
    range: ["grave"],
    description: "If this Ritual Summoned card is destroyed: You can Special Summon \"Drytron\" monsters from your GY, except \"Drytron Meteonis Quadrantids\", whose combined ATK equals exactly 4000.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            names: ["drytron"],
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
}, { name: "Drytron Meteonis Quadrantids" });
