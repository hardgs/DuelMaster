// GENERATED from 16759958.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_pay, kit_target } from '../kit.js';

export default defineCard(16759958, (c) => {
  c.quick({
    range: ["hand", "grave"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can discard this card, then target 1 \"Aroma\" monster in your Graveyard; gain LP equal to that target's ATK.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discardSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["aroma"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "While your LP is higher than your opponent's, you control an \"Aroma\" monster, and this card is in your Graveyard: You can Special Summon this card, but banish it when it leaves the field.",
    condition: (g) => {
      return (((len(kit_candidates({
        t: "cards",
        who: "me",
        where: "field",
        filter: {
          names: ["aroma"],
          kind: "monster",
        },
      }, g)) > 0) && (g.lp(g.player) > g.lp(g.opponent))) && (g.freeMonsterZones(g.player) > 0));
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Aromaseraphy Angelica" });
