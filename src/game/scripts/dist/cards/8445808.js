// GENERATED from 8445808.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(8445808, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Cannot be destroyed by battle.",
    props: ["indestructible_battle"],
  });
  c.ignition({
    range: ["monster"],
    description: "At the end of the Damage Step, if this card battled an opponent's monster: You can activate 1 of these effects; ● Place 1 Maiden Counter on 1 face-up monster your opponent controls.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Take control of 1 monster your opponent controls with a Maiden Counter."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "control",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          who: "me",
        });
      }
    },
  });
}, { name: "Maiden in Love" });
