// GENERATED from 48340269.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(48340269, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Apply this effect based on the number of \"Angelechy\" Monster Cards on the field.\n● 1 to 4: Negate the effects of 1 face-up card your opponent controls.\n● 5+: Banish all cards your opponent controls.\nYou can banish this card from your GY; send 1 \"Angelechy\" card from your hand or face-up field to the",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "opponent",
          where: "field",
          filter: {
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        prop: "negated_effects",
        dur: "permanent",
      });
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "opponent",
          where: "field",
          filter: [],
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "hand",
          filter: {
            names: ["angelechy"],
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Angelechy Verdict" });
