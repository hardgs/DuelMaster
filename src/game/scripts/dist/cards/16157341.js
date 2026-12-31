// GENERATED from 16157341.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_pay, kit_target } from '../kit.js';

export default defineCard(16157341, (c) => {
  c.trigger({
    range: ["monster", "hand"],
    speed: 1,
    description: "During your Main Phase 1: You can send this card from your hand to the Graveyard, then target 1 \"Bujin\" monster you control; this turn, if it attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0);
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendSelfGrave",
      }) === false)) {
        return false;
      }
      return true;
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          names: ["bujin"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Bujingi Ibis" });
