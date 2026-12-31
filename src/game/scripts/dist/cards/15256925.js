// GENERATED from 15256925.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(15256925, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "If you control a Level 8 or higher Spellcaster-Type monster: Banish 1 card on the field face-down.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            faceUp: false,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        faceDown: true,
      });
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "If this card in its owner's Spell & Trap Zone is destroyed by an opponent's card effect: You can Special Summon 1 \"Magician of Black Chaos\" or \"Dark Magician of Chaos\" from your Deck, ignoring its Summoning conditions.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["magician of black chaos", "dark magician of chaos"],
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
}, { name: "Chaos Scepter Blast" });
