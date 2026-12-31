// GENERATED from 82661630.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(82661630, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can only control 1 \"Ryu-Ge Realm - Dino Domains\". \"Ryu-Ge\" monsters you control gain 300 ATK. \"Ryu-Ge\" Pendulum Monsters, and Level 10 or higher monsters whose original Type is Dinosaur, that you control, gain this effect.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Once per turn, when an effect of a monster on the field with less ATK than this "], "Choose an effect");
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
          op: "negate",
        });
      }
    },
  });
}, { name: "Ryu-Ge Realm - Dino Domains" });
