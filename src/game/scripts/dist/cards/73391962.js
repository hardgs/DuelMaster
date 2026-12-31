// GENERATED from 73391962.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(73391962, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Monsters your opponent controls lose 500 ATK/DEF for each \"Azamina\" monster you control.",
    stat: {
      atk: -500,
      def: -500,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && kit_matches({
        names: ["azamina"],
        kind: "monster",
      }, t, g));
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "fusion_summoned",
    description: "If this card is Fusion Summoned: You can add 1 \"Azamina\" or \"Sinful Spoils\" card from your Deck to your hand.",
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
            names: ["azamina", "sinful spoils"],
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
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "battle_destroyed",
    description: "If this card is destroyed by battle or card effect: You can add 1 \"Sinful Spoils\" Spell from your Deck to your hand.",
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
            names: ["sinful spoils"],
            kind: "spell",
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
}, { name: "Azamina Mu Rcielago" });
