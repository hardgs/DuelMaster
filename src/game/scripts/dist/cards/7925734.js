// GENERATED from 7925734.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(7925734, (c) => {
  c.ignition({
    range: ["hand", "banished"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can reveal this card in your hand; banish (face-up) 1 random face-down card from your Extra Deck, then, Special Summon this card if the banished card was a Link Monster.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    cost: (g) => {
      g.reveal([g.card]);
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "me",
          where: ["extra", "deck"],
          filter: {
            faceUp: false,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        faceDown: true,
      });
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Otherwise, discard this card, and if you do, draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Link Apple" });
