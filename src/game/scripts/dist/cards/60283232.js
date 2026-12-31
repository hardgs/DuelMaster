// GENERATED from 60283232.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_pay, kit_target } from '../kit.js';

export default defineCard(60283232, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    description: "During your Main Phase, you can: Immediately after this effect resolves, Normal Summon 1 Level 4 or lower monster, also you cannot Special Summon monsters from the Extra Deck for the rest of this turn, except Synchro Monsters.",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0);
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["grave"],
    description: "You can banish this card from your GY, then target 1 Synchro Monster you control; reduce its Level by up to 4.",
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
          isSynchro: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Wheel Synchron" });
