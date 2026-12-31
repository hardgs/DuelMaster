// GENERATED from 56704140.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(56704140, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "Discard 1 card and declare 1 Attribute. This card cannot be selected as an attack target by monsters with that Attribute. This effect can only be used once while this card is face-up on the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: [],
      });
    },
  });
}, { name: "Geomancer of the Ice Barrier" });
