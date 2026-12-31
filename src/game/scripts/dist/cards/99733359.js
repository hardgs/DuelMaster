// GENERATED from 99733359.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(99733359, (c) => {
  c.ignition({
    range: ["grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During damage calculation, if your opponent's monster attacks while this card is in your Graveyard: You can pay 1000 LP; Special Summon this card, and if you do, you take no battle damage from that battle, but banish this card when it leaves the field (this is a Quick Effect).",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: async (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Stegocyber" });
