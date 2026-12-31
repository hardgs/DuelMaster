// GENERATED from 9453320.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_pay, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(9453320, (c) => {
  c.continuous({
    range: ["monster"],
    description: "WATER monsters you control gain 300 ATK/DEF for each material attached to this card.",
    stat: {
      atk: 300,
      def: 300,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        attribute: "WATER",
        kind: "monster",
      }, t, g));
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "xyz_summoned",
    description: "If this card is Xyz Summoned: You can target 1 Level 7 or lower Fish, Sea Serpent, or Aqua monster in your GY; Special Summon it.",
    condition: (g) => {
      return kit_self_ok(g, "card");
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
          race: "Sea Serpent",
          kind: "monster",
          levelMax: 7,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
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
  c.ignition({
    range: ["monster"],
    description: "You can detach 1 material from this card; Set 1 \"Abyss-\" Trap from your Deck.",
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
      await kit_op(g, {
        op: "setCard",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["abyss-"],
            kind: "trap",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Abysstrite, the Atlantean Spirit" });
