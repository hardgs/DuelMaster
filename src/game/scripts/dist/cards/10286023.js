// GENERATED from 10286023.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op, kit_target } from '../kit.js';

export default defineCard(10286023, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can draw 1 card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
  c.ignition({
    range: ["grave"],
    description: "return it to the Extra Deck",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      return kit_check_cond(g, {
        t: "selfLocation",
        where: "grave",
      });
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
          where: "grave",
          who: "me",
          kind: "monster",
          attribute: "WATER",
          isSynchro: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toExtra",
        sel: {
          t: "target",
        },
      });
    },
  });
}, { name: "Adamancipator Crystal - Dragite" });
