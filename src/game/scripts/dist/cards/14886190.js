// GENERATED from 14886190.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(14886190, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Place 1 \"Virtual World Gate\" card from your Deck face-up in your Spell & Trap Zone, then you can apply any of the following effect(s) in sequence, based on the number of \"Virtual World Gate\" cards you control.\n● 2+: All \"Virtual World\" monsters you control gain 200 ATK this turn.\n● 3+: Send the top ",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            names: [" cards you control.\n● 2+: all "],
            kind: "monster",
          },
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
        op: "mill",
        who: "me",
        n: 3,
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["extra", "deck"],
          filter: {
            names: ["virtual world"],
            kind: "monster",
          },
          n: {
            min: 4,
            max: 4,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Virtual World City - Kauwloon" });
