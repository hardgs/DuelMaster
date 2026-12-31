// GENERATED from 42431833.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_matches, kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(42431833, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "All Level/Rank/Link 2 monsters currently on the field gain 1400 ATK/DEF until the end of this turn.",
    stat: {
      atk: 1400,
      def: 1400,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        kind: "monster",
        isLink: true,
      }, t, g);
    },
  });
  c.trigger({
    range: ["spell", "field"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
      group: "all",
    },
    description: "During your Main Phase: You can banish this card from your GY, then target 1 Level/Rank/Link 2 monster you control; it gains 1400 ATK until the end of your opponent's turn.",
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
          kind: "monster",
          isLink: true,
        },
      });
    },
    operation: async (g) => {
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
        atk: 1400,
        dur: "end_turn",
      });
    },
  });
}, { name: "Spright Gamma Burst" });
