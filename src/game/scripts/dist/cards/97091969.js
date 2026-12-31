// GENERATED from 97091969.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(97091969, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If an \"Armed Dragon\" monster(s) you control would be destroyed by card effect, you can send this card to the GY instead. You can target 1 \"Armed Dragon\" monster you control, then activate 1 of these effects; ● It gains ATK equal to its Level x 100 (even if this card leaves the field).",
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
          names: ["armed dragon"],
          race: "Dragon",
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Add 1 \"Armed Dragon\" monster with an equal or lower Level than it from your GY t"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "grave",
            filter: {
              names: ["armed dragon"],
              race: "Dragon",
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          reveal: true,
        });
      }
    },
  });
}, { name: "Armed Dragon Lightning" });
