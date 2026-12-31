// GENERATED from 79980427.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(79980427, (c) => {
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can send 1 other card from your hand or field to the GY; place this card face-up in its owner's Spell & Trap Zone as a Continuous Spell, and if you do, Special Summon up to 2 \"Winter Raven\" monsters with different names from each other from your Deck, except \"Mart, Knight of the Winter Raven\".",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["winter raven"],
            kind: "monster",
            excludeSelf: true,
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
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "attack_declared",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When a monster declares an attack and this card is a Continuous Spell: You can target 1 \"Winter Raven\" Monster Card in your Spell & Trap Zone; Special Summon it.",
    condition: (g) => {
      return (g.attack != null);
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "spelltrap",
        who: "me",
        filter: {
          names: ["winter raven"],
          kind: "spelltrap",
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
}, { name: "Mart, Knight of the Winter Raven" });
