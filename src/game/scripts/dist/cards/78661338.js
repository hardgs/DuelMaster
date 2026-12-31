// GENERATED from 78661338.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(78661338, (c) => {
  c.trigger({
    range: ["monster", "spell", "field", "hand"],
    speed: 1,
    event: "special_summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If your opponent Special Summons a Link Monster(s) (except during the Damage Step): You can Special Summon this card from your hand, draw cards equal to the number of Link Monsters your opponent controls +1, then shuffle cards from your hand into the Deck equal to the number of Link Monsters they co",
    condition: (g) => {
      return ((g.event.player !== g.player) && (g.freeMonsterZones(g.player) > 0));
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
          where: "field",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "shuffle",
      });
    },
  });
  c.quick({
    range: ["monster"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When your opponent activates a card or effect that targets a monster(s) you control (Quick Effect): You can discard 1 card; negate the activation, and if you do, destroy it.",
    condition: (g) => {
      return ((g.chainLink != null) && (g.chainLink.player !== g.player));
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: [],
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: true,
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Fantastical Dragon Phantazmay" });
