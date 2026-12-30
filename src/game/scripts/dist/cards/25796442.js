// GENERATED from 25796442.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(25796442, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You take no battle damage from attacks involving a Ritual Monster you control.",
    operation: async (g) => {
      await kit_op(g, {
        op: "noBattleDamage",
        who: "me",
      });
    },
  });
}, { name: "Ritual Cage" });
