// GENERATED from 73240432.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(73240432, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "All Fusion Monsters you control gain 300 ATK.",
    stat: {
      atk: 300,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        kind: "monster",
        isFusion: true,
      }, t, g));
    },
  });
  c.ignition({
    range: ["spell", "field"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "if a \"Frightfur\" Fusion Monster(s) is Fusion Summoned to your field (except during the Damage Step): You can draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is Special Summoned: You can inflict 200 damage to your opponent for each \"Frightfur\" monster in your GY.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 200,
        who: "opponent",
      });
    },
  });
}, { name: "Edge Imp Cotton Eater" });
