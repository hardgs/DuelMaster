// GENERATED from 46128076.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(46128076, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    description: "During your Standby Phase, inflict 300 damage to your opponent for each monster they control.",
    condition: (g) => {
      return ((g.phase === "standby") && g.isMyTurn);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "damage",
        n: 300,
        who: "opponent",
      });
    },
  });
}, { name: "Ebon Magician Curran" });
