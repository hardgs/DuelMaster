// GENERATED from 50275295.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(50275295, (c) => {
  c.activate({
    range: ["grave"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can banish 1 \"Virtual World\" card from your GY, then target 1 face-up monster on the field; negate its effects until the end of this turn (even if this card leaves the field).",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        from: "grave",
        n: 1,
        filter: {
          names: ["virtual world"],
        },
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
        who: "both",
        filter: {
          kind: "monster",
          faceUp: true,
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "negated_effects",
        dur: "end_turn",
      });
    },
  });
  c.activate({
    range: ["grave"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can banish this card from your GY; add 1 \"Virtual World\" monster from your Deck to your hand, then send 1 card from your hand to the GY.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["virtual world"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "hand",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Virtual World Gate - Qinglong" });
