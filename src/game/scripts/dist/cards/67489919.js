// GENERATED from 67489919.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(67489919, (c) => {
  c.continuous({
    range: ["monster"],
    description: "While you control a Token, this card cannot be destroyed by battle or card effects.",
    props: ["indestructible_battle", "indestructible_effect"],
  });
  c.ignition({
    range: ["grave"],
    description: "If your opponent controls a monster and you control no monsters: You can banish this card from your Graveyard; Special Summon 1 \"Mecha Phantom Beast Token\" (Machine-Type/WIND/Level 3/ATK 0/DEF 0).",
    condition: (g) => {
      return (len(g.monsters(g.player)) === 0);
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Mecha Phantom Beast",
        atk: 0,
        def: 0,
        level: 3,
        attribute: "WIND",
      });
    },
  });
}, { name: "Mecha Phantom Beast Blue Impala" });
