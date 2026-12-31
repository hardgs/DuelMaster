// GENERATED from 18158393.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(18158393, (c) => {
  c.activate({
    range: ["grave"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When a Spell/Trap Card, or monster effect, is activated while you control a Synchro Monster: Negate the activation, then if you have \"Visas Starfrost\", or a monster with 1500 ATK/2100 DEF, on your field or in your GY, you can destroy that negated card.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.activate({
    range: ["grave"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can banish this card from your GY, then target up to 3 \"Mannadium\" monsters in your GY; shuffle them into the Deck.",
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
          max: 3,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["mannadium"],
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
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
        pos: "shuffle",
      });
    },
  });
}, { name: "Mannadium Reframing" });
