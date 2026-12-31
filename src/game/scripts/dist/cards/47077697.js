// GENERATED from 47077697.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_pay } from '../kit.js';

export default defineCard(47077697, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Monsters your opponent controls lose 300 ATK/DEF.",
    stat: {
      atk: -300,
      def: -300,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && kit_matches({
        kind: "monster",
      }, t, g));
    },
  });
  c.ignition({
    range: ["hand"],
    description: "You can Tribute 1 Reptile monster; Special Summon this card from your hand.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          race: "Reptile",
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can Tribute 1 monster; all monsters your opponent currently controls lose ATK/DEF equal to the original ATK of the Tributed monster, until the end of this turn.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Urubonus, the Avatar of Malice" });
