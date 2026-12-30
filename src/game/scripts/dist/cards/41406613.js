// GENERATED from 41406613.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(41406613, (c) => {
  c.ignition({
    range: ["grave"],
    description: "You can Special Summon this card (from your GY) by returning 1 Level 7 or lower \"Dark World\" monster you control to the hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can add 1 Level 5 or higher \"Dark World\" monster from your Deck to your hand, except \"Reign-Beaux, Overking of Dark World\", then, if this card was discarded from your hand to your GY by an opponent's card effect",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            where: "hand",
            who: "me",
            kind: "monster",
            attribute: "DARK",
            names: ["dark world"],
            exclude: "deck",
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
  c.ignition({
    range: ["monster"],
    description: "you can Special Summon 1 Level 4 or lower \"Dark World\" monster from your Deck or GY to either field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "both",
          where: "deck",
          filter: {
            where: "deck",
            who: "both",
            kind: "monster",
            attribute: "DARK",
            names: ["dark world"],
            levelMax: 4,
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
}, { name: "Reign-Beaux, Overking of Dark World" });
