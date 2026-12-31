// GENERATED from 80831721.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(80831721, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If you have a \"Winged Kuriboh\" monster in your GY: Pay half your LP; add 1 \"Polymerization\" Spell or \"Fusion\" Spell from your Deck to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["polymerization", "fusion"],
            kind: "spell",
            isFusion: true,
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
  c.activate({
    range: ["grave"],
    speed: 1,
    description: "If this card is in your GY: You can banish 3 copies of \"Sabatiel - The Philosopher's Stone\" from your GY, then target 1 monster on the field; it gains ATK equal to the ATK of the monster on the field with the highest ATK (your choice, if tied), until the end of this turn.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        from: "grave",
        n: 3,
        filter: {
          names: ["sabatiel - the philosopher's stone"],
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "both",
        filter: {
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "statPer",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        source: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
          },
        },
        key: "atk",
        dur: "permanent",
      });
    },
  });
}, { name: "Sabatiel - The Philosopher's Stone" });
