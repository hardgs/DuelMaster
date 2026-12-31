// GENERATED from 44026393.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(44026393, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can discard 1 card; Special Summon 1 \"Mecha Phantom Beast Token\" (Machine/WIND/Level 3/ATK 0/DEF 0), also you can only use \"Mecha Phantom Beast\" monsters as Fusion, Synchro, Xyz, or Link Material for a Summon, for the rest of this turn.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: [],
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
  c.continuous({
    range: ["monster"],
    description: "While you control a Token, this card cannot be destroyed by battle or card effects.",
    props: ["indestructible_battle", "indestructible_effect"],
  });
}, { name: "Mecha Phantom Beast Raiten" });
