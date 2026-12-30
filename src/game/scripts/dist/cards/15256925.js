// GENERATED from 15256925.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(15256925, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Banish 1 card on the field face-down.",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "control",
        who: "me",
        filter: {
          where: "field",
          who: "both",
          kind: "monster",
          race: "Spellcaster",
          levelMin: 8,
        },
        n: {
          min: 1,
          max: 1,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            where: "field",
            who: "both",
            kind: "any",
            faceUp: false,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.activate({
    range: ["hand"],
    description: "You can Special Summon 1 \"Magician of Black Chaos\" or \"Dark Magician of Chaos\" from your Deck, ignoring its Summoning conditions.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            attribute: "DARK",
            names: ["magician of black chaos"],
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
}, { name: "Chaos Scepter Blast" });
