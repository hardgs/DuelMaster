// GENERATED from 51339637.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(51339637, (c) => {
  c.activate({
    range: ["set"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "all",
    },
    description: "When a Spell/Trap Card, or monster effect, is activated while you control a \"Salamangreat\" Link Monster: Negate the activation, and if you do, destroy that card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
        destroy: true,
      });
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
    },
  });
  c.activate({
    range: ["set"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "all",
    },
    description: "While this card is in the GY, if a \"Salamangreat\" Link Monster is Link Summoned to your field using a monster with its same name as material: You can Set this card, but banish it when it leaves the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "setCard",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Salamangreat Roar" });
