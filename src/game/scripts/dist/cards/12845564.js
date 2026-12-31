// GENERATED from 12845564.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(12845564, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "This card gains the following effects, based on the number of \"Angelechy\" Monster Cards in your Spell & Trap Zone.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["1+: Once per turn, during your opponent's Standby Phase: You can draw 1 card.", "2+: When your opponent would Special Summon a monster(s), you choose the zone(s)", "3+: Once per turn, you can activate 1 \"Angelechy\" Trap Card the turn it was Set.", "4+: Once per turn, when your opponent Special Summons a monster(s) (except durin", "5: Once per turn: You can Special Summon 1 \"Angelechy\" monster from your Extra D"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "draw",
          n: 1,
          who: "me",
        });
      }
      if ((opt === 2)) {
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
      }
      if ((opt === 4)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
      if ((opt === 5)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: ["extra", "deck"],
            filter: {
              names: ["angelechy"],
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "attack",
        });
      }
    },
  });
}, { name: "Angelechy Endgame Problem" });
