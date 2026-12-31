// GENERATED from 58811192.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(58811192, (c) => {
  c.continuous({
    range: ["monster"],
    description: "\"Ritual Beast\" monsters this card points to gain 600 ATK/DEF.",
    stat: {
      atk: 600,
      def: 600,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        names: ["ritual beast"],
        race: "Beast",
        kind: "monster",
        isRitual: true,
      }, t, g);
    },
  });
  c.ignition({
    range: ["hand", "grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can banish 1 \"Ritual Beast\" card from your GY; immediately after this effect resolves, Normal Summon 1 \"Ritual Beast\" monster from your hand.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        from: "grave",
        n: 1,
        filter: {
          names: ["ritual beast"],
          race: "Beast",
          isRitual: true,
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
  c.quick({
    range: ["banished"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can return this card you control to the Extra Deck, then target 2 of your banished monsters (1 \"Ritual Beast Tamer\" monster and 1 \"Spiritual Beast\" monster); Special Summon them in Defense Position.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "banished",
        who: "me",
        filter: {
          names: ["ritual beast tamer", "spiritual beast"],
          race: "Beast",
          kind: "monster",
          isRitual: true,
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
        pos: "defense",
      });
    },
  });
}, { name: "Ritual Beast Ulti-Kimunfalcos" });
