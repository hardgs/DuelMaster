// GENERATED from 94432298.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(94432298, (c) => {
  c.trigger({
    range: ["spell", "field"],
    speed: 2,
    event: "phase_start",
    description: "During each of your Standby Phases: You can send up to 2 \"Infernoid\" monsters from your Deck to the Graveyard. If you control a monster that is not an \"Infernoid\" monster, send this card to the Graveyard.",
    condition: (g) => {
      return ((g.phase === "standby") && g.isMyTurn);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "deck",
          filter: {
            names: ["infernoid"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 2,
          },
        },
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
}, { name: "Void Launch" });
