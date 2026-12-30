// GENERATED from 43871165.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(43871165, (c) => {
  c.ignition({
    range: ["spell"],
    description: "You can destroy this card and 1 \"Power Patron\" or \"DoomZ\" monster in your hand or face-up field",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    condition: (g) => {
      let $0;
      return (T($0 = kit_check_cond(g, {
        t: "phase",
        phase: "main1",
        who: "me",
      })) ? kit_check_cond(g, {
        t: "phase",
        phase: "main1",
        who: "me",
      }) : $0);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "destroy this card, and if you do, Special Summon 1 \"Jupiter the Power Patron of Destruction\" from your Extra Deck (this is treated as an Xyz Summon)",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "self",
        },
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "You can add 1 \"Power Patron\" or \"DoomZ\" Spell/Trap from your Deck to your hand.",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            where: "deck",
            who: "me",
            kind: "monster",
            names: ["power patron"],
            exclude: "deck",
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
}, { name: "Jupredo the Shademachine Power Patron" });
