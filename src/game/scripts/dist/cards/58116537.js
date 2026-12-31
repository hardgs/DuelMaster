// GENERATED from 58116537.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(58116537, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you control \"Ancient Warriors\" monsters with 2 or more different Attributes: You can declare 1 Attribute; your opponent cannot activate the effects of monsters they currently control with that Attribute, until the end of this turn (even if this card leaves the field). If your opponent Special Sum",
    operation: async (g) => {
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            names: ["ancient warriors"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 300,
        dur: "end_turn",
      });
    },
  });
}, { name: "Ancient Warriors Saga - Sun-Liu Alliance" });
