// GENERATED from 32549749.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(32549749, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Activate 1 of the following effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Target 1 face-up monster you control; it gains 800 ATK until the end of this tur", "Target 1 Equip Spell in either GY; Set it to your field, or equip it to 1 approp"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "stat",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          atk: 800,
          dur: "end_turn",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "setCard",
          sel: {
            t: "cards",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
            where: "grave",
            who: "both",
            filter: {
              kind: "spell",
            },
          },
        });
      }
    },
  });
}, { name: "Arms Regeneration" });
