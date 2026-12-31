// GENERATED from 92501449.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(92501449, (c) => {
  c.activate({
    range: ["grave"],
    speed: 2,
    description: "Pay 2000 LP, then declare 1 Normal Monster Card name; the declared Normal Monsters and \"Primite\" monsters you control cannot be destroyed by battle (until the end of your opponent's turn), then if you control no monsters, you can Special Summon 1 declared Normal Monster from your Deck in Defense Pos",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            names: ["primite"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "indestructible_battle",
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            kind: "monster",
            isNormal: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "defense",
      });
      await kit_op(g, {
        op: "banish",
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
        op: "banish",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Primite Roar" });
