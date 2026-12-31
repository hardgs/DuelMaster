// GENERATED from 71564150.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(71564150, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can discard 1 card; gain control of all face-up Level 3 or lower monsters your opponent controls, until the End Phase.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: [],
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "control",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
            levelMax: 3,
            faceUp: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        who: "me",
      });
    },
  });
}, { name: "Perditious Puppeteer" });
