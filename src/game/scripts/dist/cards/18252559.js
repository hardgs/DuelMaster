// GENERATED from 18252559.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(18252559, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Inflict 300 damage to your opponent for each card they control.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 300,
        who: "opponent",
      });
    },
  });
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If this card you control is destroyed by an opponent's card and sent to your Graveyard: Inflict 1000 damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 1000,
        who: "opponent",
      });
    },
  });
}, { name: "Secret Blast" });
