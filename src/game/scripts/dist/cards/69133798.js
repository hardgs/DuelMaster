// GENERATED from 69133798.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(69133798, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can Tribute Summon this card face-up by Tributing 1 Zombie monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            race: "Zombie",
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    description: "At the start of your Main Phase 1, if you have this card, and 2 or more Zombie monsters other than \"Daidara-Bocchi\", in your GY: You can discard 1 card; add this card to your hand.",
    condition: (g) => {
      return (((g.phase === "main1") || (("main1" === "main1") && (g.phase === "main2"))) && g.isMyTurn);
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: [],
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Daidara-Bocchi" });
