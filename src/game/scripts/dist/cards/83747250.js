// GENERATED from 83747250.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(83747250, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Target 1 face-up monster you control; banish any number of \"Lightsworn\" monsters from your GY, and if you do, that monster gains 200 ATK and DEF for each monster banished by this effect, until the end of this turn.",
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
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            names: ["lightsworn"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        atk: 200,
        dur: "end_turn",
      });
    },
  });
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If this card is sent from the Deck to the GY by a \"Lightsworn\" monster's effect: You can activate this effect; this turn, \"Lightsworn\" monsters you control cannot be destroyed by battle or card effects.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            names: ["lightsworn"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "indestructible_battle",
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            names: ["lightsworn"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "indestructible_effect",
        dur: "end_turn",
      });
    },
  });
}, { name: "Twilight Cloth" });
