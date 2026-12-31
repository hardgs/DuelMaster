// GENERATED from 40945356.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(40945356, (c) => {
  c.quick({
    range: ["monster"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can discard 1 \"Ninja\" monster, then activate 1 of these effects; ● This turn, \"Ninja\" monsters and \"Ninjitsu Art\" cards you control cannot be destroyed by battle or card effects.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: {
          names: ["ninja"],
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["1 \"Ninja\" monster you control gains 1000 ATK until the end of this turn."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "stat",
          sel: {
            t: "cards",
            who: "me",
            where: "monster",
            filter: {
              names: ["ninja"],
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          atk: 1000,
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Twilight Ninja Nichirin, the Chunin" });
