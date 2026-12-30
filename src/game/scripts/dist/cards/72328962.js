// GENERATED from 72328962.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_check_cond, kit_op } from '../kit.js';

export default defineCard(72328962, (c) => {
  c.ignition({
    range: ["grave"],
    description: "You can send 2 cards from your hand to the GY, except \"Fabled Soulkius\";",
    condition: (g) => {
      return kit_check_cond(g, {
        t: "selfLocation",
        where: "grave",
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "discard",
        n: 2,
        who: "me",
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "self",
        },
        pos: "attack",
      });
    },
  });
}, { name: "Fabled Soulkius" });
