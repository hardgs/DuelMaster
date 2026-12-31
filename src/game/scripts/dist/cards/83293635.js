// GENERATED from 83293635.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(83293635, (c) => {
  c.activate({
    range: ["grave"],
    speed: 2,
    description: "During the Battle Phase, if a monster(s) is destroyed by battle or card effect: Target 1 \"Number\" Xyz Monster in your GY; Special Summon from your Extra Deck 1 \"Number C\" monster with the same Type but 1 Rank higher, and if you do, attach that monster to it as material, then, if you Special Summoned",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["number"],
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
            names: ["number c"],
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
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["seventh", "barian's", "rank-up-magic", "seventh force"],
            kind: "spelltrap",
            isQuickPlay: true,
            exclude: "seventh force",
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
}, { name: "Seventh Force" });
