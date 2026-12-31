// GENERATED from 4661345.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(4661345, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "attack_declared",
    description: "When an opponent's monster declares an attack: Negate that attack, then you can Special Summon up to 2 \"Cubic\" monsters from your hand and/or Deck, ignoring their Summoning conditions.",
    condition: (g) => {
      return ((g.attack != null) && (g.attack.player !== g.player));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "hand"],
          filter: {
            names: ["cubic"],
            kind: "monster",
          },
          n: {
            min: 2,
            max: 2,
          },
        },
        pos: "attack",
      });
    },
  });
  c.activate({
    range: ["grave"],
    speed: 3,
    description: "You can banish this card from your GY, then target 1 \"Cubic\" card you control; this turn, negate any card or effect activated by your opponent that targeted that card.",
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
        where: "field",
        who: "me",
        filter: {
          names: ["cubic"],
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Cubic Defense" });
