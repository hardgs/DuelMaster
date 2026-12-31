// GENERATED from 62528292.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_op } from '../kit.js';

export default defineCard(62528292, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You must send this card to the GY during your 2nd Standby Phase after activation.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during your Main Phase: Toss a coin and if the result is heads, send this card to the GY.",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "If this card is sent from the Spell & Trap Zone to the GY: You can activate this effect; this turn, your opponent cannot activate cards or effects in response to the activation of your \"Ancient Warriors\" cards and effects, also until the end of the turn, all \"Ancient Warriors\" Effect Monsters you cu",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["When this card declares an attack: You can destroy 1 card your opponent controls"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
    },
  });
}, { name: "Ancient Warriors Saga - East-by-South Winds" });
