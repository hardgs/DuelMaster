// GENERATED from 89544521.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89544521, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "This card gains 500 ATK and DEF for each \"Deskbot\" card on the field. You can only use 1 of the following effects of \"Deskbot Jet\" per turn, and only once that turn.\n● You can target 1 \"Deskbot\" card you control; destroy it, and if you do, Special Summon 1 \"Deskbot\" monster from your Deck.\n● You can",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 500,
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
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
          where: "deck",
          filter: {
            names: ["deskbot"],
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
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Deskbot Jet" });
