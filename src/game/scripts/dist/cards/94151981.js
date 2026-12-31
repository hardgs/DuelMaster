// GENERATED from 94151981.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(94151981, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can detach 2 materials from this card; draw 1 card.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "detach",
        n: 2,
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
  c.ignition({
    range: ["spell", "field"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Apply these effects while this card is equipped to a monster.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["If the equipped monster battles, until the end of the Damage Step, your opponent", "If the equipped monster is an Xyz Monster, your opponent cannot target it with c"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "lock",
          who: "opponent",
          dur: "end_turn",
        });
        await kit_op(g, {
          op: "addProp",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              kind: "monster",
              faceUp: true,
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          prop: "negated_effects",
          dur: "permanent",
        });
      }
    },
  });
}, { name: "Xyz Armor Torpedo" });
