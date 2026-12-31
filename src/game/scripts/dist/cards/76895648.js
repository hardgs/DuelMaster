// GENERATED from 76895648.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(76895648, (c) => {
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    description: "During each of your Standby Phases: Roll a six-sided die and apply the result.",
    condition: (g) => {
      return ((g.phase === "standby") && g.isMyTurn);
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["1: Discard 1 card.", "2: Your opponent discards 1 card.", "3: Draw 1 card.", "4: Your opponent draws 1 card.", "5: Destroy 1 monster your opponent controls.", "6: Destroy this card."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "discard",
          n: 1,
          filter: [],
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "discardRandom",
          who: "opponent",
          n: 1,
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "draw",
          n: 1,
          who: "me",
        });
      }
      if ((opt === 4)) {
        await kit_op(g, {
          op: "draw",
          n: 1,
          who: "opponent",
        });
      }
      if ((opt === 5)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
      if ((opt === 6)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
    },
  });
}, { name: "Dangerous Machine Type-6" });
