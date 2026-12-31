// GENERATED from 38898779.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(38898779, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    description: "When this card is Special Summoned, you can send up to 2 Warrior-Type monsters from your Deck to the Graveyard.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: {
            race: "Warrior",
            kind: "monster",
          },
          n: {
            min: 1,
            max: 2,
          },
        },
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "All monsters your opponent controls lose 100 ATK for every Warrior-Type monster in your Graveyard.",
    stat: {
      atk: -100,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && kit_matches({
        race: "Warrior",
        kind: "monster",
      }, t, g));
    },
  });
  c.ignition({
    range: ["grave"],
    description: "When this card on the field is destroyed, you can Special Summon 1 \"Colossal Fighter\" from your Graveyard.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            names: ["colossal fighter"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Colossal Fighter/Assault Mode" });
