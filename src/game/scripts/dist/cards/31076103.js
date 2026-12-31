// GENERATED from 31076103.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(31076103, (c) => {
  c.trigger({
    range: ["spell", "field"],
    speed: 2,
    event: "phase_start",
    mandatory: true,
    description: "During each of your opponent's End Phases, place 1 card face-up on your side of the field from your hand or Deck in this order: \"The Second Sarcophagus\", \"The Third Sarcophagus\". If 1 Sarcophagus card is removed from your side of the field, all of them on your side of the field are sent to the Grave",
    condition: (g) => {
      return ((g.phase === "end") && !((g.isMyTurn != null && g.isMyTurn !== false)));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: [],
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "hand"],
          filter: {
            names: ["spirit of the pharaoh"],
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
}, { name: "The First Sarcophagus" });
