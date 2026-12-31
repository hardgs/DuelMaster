// GENERATED from 46955132.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(46955132, (c) => {
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "all",
    },
    description: "If your opponent Normal or Special Summons a monster(s) (except during the Damage Step): You can Special Summon this card from your hand, then you can Fusion Summon 1 \"Melffy\" Fusion Monster from your Extra Deck, using monsters from your hand or field.",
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
        op: "extraSummon",
        kind: "fusion",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            names: ["melffy"],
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
          where: ["hand", "monster"],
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
    },
  });
  c.trigger({
    range: ["monster", "hand"],
    speed: 1,
    event: "summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "all",
    },
    description: "If this card is Normal or Special Summoned: You can add 1 \"Melffy\" monster from your Deck to your hand, then if you added a Normal Monster, you can Special Summon any number of Beast monsters from your hand.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["melffy"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            race: "Beast",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Melffy Rabbys" });
