// GENERATED from 26732909.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(26732909, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    description: "During your End Phase, if you have activated a \"Spellbook\" Spell Card previously this turn: You can banish this card from the field; add both 1 Level 5 or higher LIGHT or DARK Spellcaster-Type monster and 1 \"Spellbook\" Spell Card from your Deck to your hand.",
    condition: (g) => {
      return ((g.phase === "end") && g.isMyTurn);
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["spellbook"],
            race: "Spellcaster",
            attribute: "LIGHT",
            kind: "spell",
            levelMin: 5,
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
}, { name: "Justice of Prophecy" });
