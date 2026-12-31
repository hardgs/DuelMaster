// GENERATED from 55154344.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(55154344, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can only control 1 \"Ryu-Ge Realm - Wyrm Winds\". Any monster sent from the field to the GY during your opponent's turn is banished instead. \"Ryu-Ge\" Pendulum Monsters, and Level 10 or higher monsters whose original Type is Wyrm, that you control, gain this effect.\n● Once per opponent's turn (Quic",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "me",
          where: "spelltrap",
          filter: {
            names: ["ryu-ge"],
            kind: "spell",
            isContinuous: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "bottom",
      });
      await kit_op(g, {
        op: "setStat",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        key: "atk",
        value: 0,
      });
    },
  });
}, { name: "Ryu-Ge Realm - Wyrm Winds" });
