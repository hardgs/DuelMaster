// GENERATED from 88477149.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(88477149, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Special Summon 2 \"Ice Pillar Tokens\" (Aqua/WATER/Level 4/ATK 1900/DEF 1200) in Defense Position, also you cannot Special Summon from the Extra Deck for the rest of this turn after this card resolves.",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 2,
        name: "Ice Pillar Tokens",
        atk: 0,
        def: 0,
        level: 4,
        attribute: "WATER",
        pos: "defense",
      });
    },
  });
  c.trigger({
    range: ["spell", "field"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During your Main Phase: You can banish this card from your GY; immediately after this effect resolves, Normal Summon 1 WATER monster.",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0);
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Twin Pillars of Ice" });
