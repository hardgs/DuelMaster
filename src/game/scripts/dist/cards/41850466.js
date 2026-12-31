// GENERATED from 41850466.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(41850466, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If a face-up \"Number C1: Numeron Chaos Gate Sunya\" you control was destroyed by a monster effect this turn: You can target 1 of your \"Numeron Network\", and 4 of your \"Number\" Xyz Monsters, that are banished or in your GY; Special Summon 1 \"Number C1000: Numerounius\" from the Extra Deck that becomes ",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: ["grave", "banished"],
        who: "me",
        filter: {
          names: ["numeron network", "number"],
          kind: "monster",
          isXyz: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["extra", "deck"],
          filter: {
            names: ["number c1000: numerounius"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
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
}, { name: "Numeron Chaos Ritual" });
