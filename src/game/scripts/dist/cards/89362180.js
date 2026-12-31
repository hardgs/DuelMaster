// GENERATED from 89362180.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(89362180, (c) => {
  c.ignition({
    range: ["monster"],
    description: "While this card is a Normal Monster on the field, you can Normal Summon it to have it become an Effect Monster with these effects.",
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["monster"],
    description: "When this card destroys an opponent's monster by battle and sends it to the Graveyard: You can Special Summon that monster to your field in Defense Position, and if you do, it becomes Zombie-Type.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "defense",
      });
    },
  });
}, { name: "Skelesaurus" });
