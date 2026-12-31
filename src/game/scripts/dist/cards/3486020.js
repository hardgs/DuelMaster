// GENERATED from 3486020.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(3486020, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "1 Tuner + 1+ non-Tuner monsters / You can only control 1 \"Yoko, the Graceful Mayakashi\". You can only use each of these effects of \"Yoko, the Graceful Mayakashi\" once per turn.\n● If a Synchro Monster in your possession whose original Level is 11 is destroyed by battle or an opponent's card effect wh",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            race: "Zombie",
            kind: "monster",
            excludeSelf: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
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
}, { name: "Yoko, the Graceful Mayakashi" });
