// GENERATED from 47658964.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(47658964, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Banish any number of \"Laval\" monsters from your Graveyard; Special Summon an equal number of \"Laval Tokens\" (Pyro-Type/FIRE/Level 1/ATK 0/DEF 0) in Defense Position.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        from: "grave",
        n: 1,
        filter: {
          names: ["laval"],
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "equal number of \"Laval Tokens",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "FIRE",
        pos: "defense",
      });
    },
  });
}, { name: "Searing Fire Wall" });
