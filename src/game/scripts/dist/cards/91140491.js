// GENERATED from 91140491.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(91140491, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Gains 200 ATK for each counter on it. You can only use 1 of the following effects of \"Seraphim Papillion\" per turn, and only once that turn.\n● If this card is Link Summoned: Place 1 counter on this card for each Insect monster used as its Link Material.\n● (Quick Effect): You can remove 1 counter fro",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 200,
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "counter",
        mode: "add",
        kind: "counter",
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
        op: "counter",
        mode: "remove",
        kind: "counter",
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
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            race: "Insect",
            kind: "monster",
            levelMax: 4,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "defense",
      });
    },
  });
}, { name: "Seraphim Papillion" });
