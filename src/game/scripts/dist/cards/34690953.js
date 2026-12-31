// GENERATED from 34690953.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_op } from '../kit.js';

export default defineCard(34690953, (c) => {
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During your Main Phase: You can Special Summon 1 \"Adventurer Token\" (Fairy/EARTH/Level 4/ATK 2000/DEF 2000) to either field, then send 1 card from your hand to the GY. You cannot Special Summon monsters the turn you activate this effect, except \"Adventurer Tokens\" and monsters that mention it. If a ",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Adventurer",
        atk: 0,
        def: 0,
        level: 4,
        attribute: "EARTH",
      });
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "monsters the turn you activate this effect, except \"Adventurer Tokens",
        atk: 0,
        def: 0,
        level: 1,
      });
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "Adventurer",
        atk: 0,
        def: 0,
        level: 1,
      });
    },
  });
}, { name: "Curse of Aramatir" });
