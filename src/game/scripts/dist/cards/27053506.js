// GENERATED from 27053506.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(27053506, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Inflict 200 damage to your opponent for each card in their hand and for each card they control.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 200,
        who: "opponent",
      });
    },
  });
}, { name: "Secret Barrel" });
