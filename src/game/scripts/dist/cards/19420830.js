// GENERATED from 19420830.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(19420830, (c) => {
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If a face-up WIND monster(s) you control is destroyed by battle or an opponent's card effect: You can Special Summon this card from your hand, then, you can place 1 Spell/Trap from the field on top of the Deck.",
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
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "spelltrap",
          filter: {
            kind: "spelltrap",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "top",
      });
    },
  });
}, { name: "Cataclysmic Cryonic Coldo" });
