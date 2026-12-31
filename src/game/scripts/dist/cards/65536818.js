// GENERATED from 65536818.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_self_ok } from '../kit.js';

export default defineCard(65536818, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    description: "If this card is Special Summoned: You can add 1 \"Yang Zing\" card from your Deck to your hand.",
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
            names: ["yang zing"],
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
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can send 1 Wyrm-Type monster from your Deck to the Graveyard; this card's Level becomes the sent monster's.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendFrom",
        from: "field",
        n: 1,
        filter: {
          race: "Wyrm",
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
  c.ignition({
    range: ["monster"],
    description: "If this face-up card leaves the field: You can Special Summon 1 \"Yang Zing\" monster from your Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["yang zing"],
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
}, { name: "Denglong, First of the Yang Zing" });
