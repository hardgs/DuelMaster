// GENERATED from 32671443.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(32671443, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Banish 1 \"Destiny HERO\" monster from your GY; add to your hand or Special Summon 1 \"Destiny HERO\" monster from your GY.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        from: "grave",
        n: 1,
        filter: {
          names: ["destiny hero"],
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            names: ["destiny hero"],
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
  c.activate({
    range: ["grave"],
    speed: 1,
    description: "You can banish this card from your GY, then target 2 \"Destiny HERO\" monsters you control; choose 1 of those monsters, its ATK becomes the other monster's ATK, until the end of this turn.",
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
          names: ["destiny hero"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Doctor D" });
