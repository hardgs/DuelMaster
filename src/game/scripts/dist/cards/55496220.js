// GENERATED from 55496220.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(55496220, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During damage calculation, if your \"Cipher\" monster battles, while another monster with its same name is on the field: You can double the ATK of your battling \"Cipher\" monster until the end of the Battle Phase.",
    operation: async (g) => {
      await kit_op(g, {
        op: "scaleStat",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            names: ["cipher"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        key: "atk",
        factor: 2,
        dur: "permanent",
      });
    },
  });
}, { name: "Cipher Interference" });
