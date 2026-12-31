// GENERATED from 4810585.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(4810585, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "activated",
    description: "If your \"Ancient Warriors\" monster battles, your opponent cannot activate any Spell/Trap Cards until the end of the Damage Step. You can only use 1 of the following effects of \"Ancient Warriors Saga - Defense of Changban\" per turn, and only once that turn.\n● At the start of your opponent's Battle Ph",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "spelltrap",
          filter: {
            kind: "spelltrap",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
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
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["ancient warriors"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Ancient Warriors Saga - Defense of Changban" });
