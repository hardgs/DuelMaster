// GENERATED from 84869738.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(84869738, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "If you control \"Supreme King Z-ARC\": Destroy as many monsters you control as possible, except \"Supreme King Z-ARC\", and if you do, Special Summon up to 4 \"Supreme King Dragon\" monsters with different names from your hand, Deck, Extra Deck, and/or GY, ignoring their Summoning conditions.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["supreme king dragon"],
            race: "Dragon",
            kind: "monster",
          },
          n: {
            min: 4,
            max: 4,
          },
        },
        pos: "attack",
      });
    },
  });
  c.activate({
    range: ["grave"],
    speed: 2,
    description: "You can banish this card from your GY, then target 1 \"Supreme King Dragon\" Xyz Monster you control; attach 2 \"Supreme King Dragon\" monsters to it as materials, from your GY and/or face-up from your Extra Deck.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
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
          names: ["supreme king dragon"],
          race: "Dragon",
          kind: "monster",
          isXyz: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Supreme Rage" });
