// GENERATED from 56321639.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(56321639, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Each time a \"Spellbook\" Spell Card is activated, place 1 Spell Counter on this card. All Spellcaster-Type monsters you control gain 100 ATK for each Spell Counter on this card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "counter",
        mode: "add",
        kind: "Spell",
        n: 1,
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            race: "Spellcaster",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 100,
        dur: "end_turn",
      });
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "When this card with Spell Counter(s) is destroyed and sent to the Graveyard: You can add 1 Spellcaster-Type monster from your Deck to your hand, whose Level is less than or equal to the number of Spell Counters that were on this card.",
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
}, { name: "Spellbook Star Hall" });
