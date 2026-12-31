// GENERATED from 57809669.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(57809669, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of these effects (but you can only use each effect of \"Hecahands Tartaros\" once per turn); ● If you control a \"Hecahands\" monster: You can target 1 Spell/Trap your opponent controls; return it to the hand.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "spelltrap",
        who: "opponent",
        filter: {
          kind: "spelltrap",
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Fusion Summon 1 \"Hecahands\" Fusion Monster from your Extra Deck, by banishing it"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "extraSummon",
          kind: "fusion",
          sel: {
            t: "search",
            who: "me",
            where: "extra",
            filter: {
              names: ["hecahands"],
              kind: "monster",
              isFusion: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          mats: {
            t: "cards",
            who: "me",
            where: ["grave", "monster"],
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
    },
  });
}, { name: "Hecahands Tartaros" });
