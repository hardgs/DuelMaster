// GENERATED from 3685372.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_pick, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(3685372, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is Special Summoned: You can add 1 \"Puppet\" Trap from your Deck to your hand.",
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
            names: ["puppet"],
            kind: "trap",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can detach 1 material from this card; Special Summon 1 monster from either GY to your opponent's field in Defense Position.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "detach",
        n: 1,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      let $0;
      let pick = await kit_pick(g, {
        t: "search",
        who: "me",
        where: "grave",
        filter: {
          kind: "monster",
        },
        n: {
          min: 1,
          max: 1,
        },
      }, "Choose a monster to Special Summon");
      $0 = pick;
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const i = $i3 + 1; const h = $0[$i3];
        if ((g.freeMonsterZones(g.opponent) > 0)) {
          g.specialSummon(h, {
            player: g.opponent,
            position: "defense",
          });
        }
      }
    },
  });
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "special_summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If a monster(s) is Special Summoned to your opponent's field (except during the Damage Step): You can target 1 of them; destroy it, and if you do, inflict damage to your opponent equal to half its original ATK.",
    condition: (g) => {
      return true;
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "both",
        filter: [],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "damagePer",
        who: "opponent",
        sel: {
          t: "event",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        stat: "atk",
        mult: 1,
      });
    },
  });
}, { name: "CXyz Gimmick Puppet Fanatix Machinix" });
