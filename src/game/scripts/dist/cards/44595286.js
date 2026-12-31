// GENERATED from 44595286.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(44595286, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If \"The Sanctuary in the Sky\" is on the field: Discard 1 LIGHT monster to the GY; apply 1 of the following effects.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: {
          attribute: "LIGHT",
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Look at your opponent's hand and discard 1 card from their hand.", "Send 1 card your opponent controls to the GY."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "discard",
          n: 1,
          filter: [],
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "cards",
            who: "opponent",
            where: "field",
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
}, { name: "Light of Judgment" });
