// GENERATED from 79016563.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(79016563, (c) => {
  c.ignition({
    range: ["monster"],
    description: "2 monsters, except Tokens\nThis card gains these effects based on the number of monsters co-linked to this card.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["1+: When a monster co-linked to this card battles your opponent's monster and in", "2: Once per turn (Quick Effect): You can target 2 face-up monsters you control; "], "Choose an effect");
      if ((opt === 2)) {
        await kit_op(g, {
          op: "scaleStat",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          key: "atk",
          factor: 0.5,
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Binary Sorceress" });
