// GENERATED from 62530723.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(62530723, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "When this card is activated: You can target 1 Level 5 or higher monster on the field; it gains 1000 ATK/DEF until the end of this turn. Negate any opponent's Spell effect that activates in the same column as a \"Mekk-Knight\" monster you control.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "both",
        filter: {
          kind: "monster",
          levelMin: 5,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 1000,
        dur: "end_turn",
      });
    },
  });
}, { name: "World Legacy Whispers" });
