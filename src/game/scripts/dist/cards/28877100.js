// GENERATED from 28877100.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(28877100, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If you control a face-up \"Gladiator Beast\" monster: For the rest of this turn, monsters you control cannot be destroyed by battle, and any Battle Damage you take is reduced to 0. After this card resolves, put it on the bottom of your Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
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
        op: "toDeck",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "bottom",
      });
    },
  });
}, { name: "Defensive Tactics" });
