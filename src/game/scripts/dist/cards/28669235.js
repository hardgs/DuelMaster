// GENERATED from 28669235.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(28669235, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can only control 1 \"Ryu-Ge Realm - Sea Spires\". Your \"Ryu-Ge\" monsters cannot be destroyed by battle. \"Ryu-Ge\" Pendulum Monsters, and Level 10 or higher monsters whose original Type is Sea Serpent, that you control, gain this effect.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Once per opponent's turn (Quick Effect): You can place 1 \"Ryu-Ge\" Continuous Spe"], "Choose an effect");
      if ((opt === 1)) {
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
          op: "toHand",
          sel: {
            t: "target",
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
}, { name: "Ryu-Ge Realm - Sea Spires" });
