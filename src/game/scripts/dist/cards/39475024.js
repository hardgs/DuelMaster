// GENERATED from 39475024.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(39475024, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "1 Tuner + 1+ non-Tuner monsters / You can only control 1 \"Gashadokuro, the Skeletal Mayakashi\". You can only use each of these effects of \"Gashadokuro, the Skeletal Mayakashi\" once per turn.\n● If a Link Monster in your possession is destroyed by battle or an opponent's card effect while this card is",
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
    },
  });
}, { name: "Gashadokuro, the Skeletal Mayakashi" });
