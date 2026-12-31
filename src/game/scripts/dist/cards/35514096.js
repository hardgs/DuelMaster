// GENERATED from 35514096.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(35514096, (c) => {
  c.ignition({
    range: ["monster"],
    description: "If this card destroys an opponent's monster by battle, select and activate 1 of these effects: ● You can attack once again in a row.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Select and destroy 1 Set card on the field.", "Special Summon 1 \"Multi Token\" (Machine-Type/LIGHT/Level 4/ATK 1200/DEF 1200)."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              faceUp: false,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "token",
          count: 1,
          name: "Multi",
          atk: 0,
          def: 0,
          level: 4,
          attribute: "LIGHT",
        });
      }
    },
  });
}, { name: "Lord British Space Fighter" });
