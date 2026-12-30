// GENERATED from 8198620.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_check_cond, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(8198620, (c) => {
  c.trigger({
    range: ["monster"],
    description: "That monster's ATK becomes 0, also, if that monster is still face-up on the field, Special Summon 1 \"Dark Soul Token\" (Zombie/DARK/Level ?/ATK ?/DEF 0).",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "attacker")) ? kit_check_cond(g, {
        t: "event",
        event: "battle_end",
      }) : $0);
    },
    mandatory: true,
    event: "battle_end",
    operation: async (g) => {
      await kit_op(g, {
        op: "setStat",
        sel: {
          t: "target",
        },
        key: "atk",
        value: 0,
      });
    },
  });
}, { name: "Dragonecro Nethersoul Dragon" });
