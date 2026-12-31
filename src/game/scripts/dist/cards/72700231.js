// GENERATED from 72700231.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op } from '../kit.js';

export default defineCard(72700231, (c) => {
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you control a \"Mayakashi\" card, other than \"Yuki-Musume, the Ice Mayakashi\" while this card is in your hand or GY: You can Special Summon this card, then send 1 Zombie monster from your Deck to the GY.",
    condition: (g) => {
      return ((len(kit_candidates({
        t: "cards",
        who: "me",
        where: "field",
        filter: {
          names: ["mayakashi"],
          kind: "monster",
        },
      }, g)) > 0) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: async (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: {
            race: "Zombie",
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
}, { name: "Yuki-Musume, the Ice Mayakashi" });
