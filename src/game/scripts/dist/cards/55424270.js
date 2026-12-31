// GENERATED from 55424270.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(55424270, (c) => {
  c.ignition({
    range: ["monster"],
    description: "Each time a Spell Card is activated, place 1 Spell Counter on this card when that Spell resolves.",
    operation: async (g) => {
      await kit_op(g, {
        op: "counter",
        mode: "add",
        kind: "Spell",
        n: 1,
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
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "battle_end",
    mandatory: true,
    description: "At the end of the Battle Phase, if this card battled, remove all Spell Counters on it.",
    operation: (g) => {
    },
  });
}, { name: "Mythical Beast Cerberus" });
