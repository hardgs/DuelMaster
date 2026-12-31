// GENERATED from 20032555.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(20032555, (c) => {
  c.ignition({
    range: ["monster"],
    description: "You can discard 1 \"Gimmick Puppet\" monster, then activate 1 of these effects; ● Inflict 800 damage to your opponent.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: {
          names: ["gimmick puppet"],
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["This card's Level becomes 8 until the End Phase."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "level",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          value: 8,
          dur: "permanent",
        });
      }
    },
  });
}, { name: "Gimmick Puppet Egg Head" });
