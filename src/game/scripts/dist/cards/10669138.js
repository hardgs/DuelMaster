// GENERATED from 10669138.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(10669138, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "link_summoned",
    description: "If this card is Link Summoned using DARK, EARTH, WATER, FIRE, and WIND Attributes: You can destroy all cards your opponent controls.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: [],
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "Cannot be destroyed by battle with a DARK, EARTH, WATER, FIRE, or WIND monster.",
    props: ["indestructible_battle"],
  });
  c.continuous({
    range: ["monster"],
    description: "Unaffected by other cards' effects.",
    props: ["indestructible_effect"],
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during your opponent's End Phase: You must banish 5 cards from your GY face-down (this is not optional), or send this card to the GY.",
    condition: (g) => {
      return ((g.phase === "end") && !((g.isMyTurn != null && g.isMyTurn !== false)));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            faceUp: false,
          },
          n: {
            min: 5,
            max: 5,
          },
        },
        faceDown: true,
      });
      await kit_op(g, {
        op: "toGrave",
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
}, { name: "Five-Headed Link Dragon" });
