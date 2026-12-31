// GENERATED from 19712214.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(19712214, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "attack_declared",
    mandatory: true,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When a monster declares an attack: Negate the attack, and if you do, Special Summon 1 \"Marincess Crystal Heart\" from your Extra Deck or GY.",
    condition: (g) => {
      return (g.attack != null);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["extra", "deck", "grave"],
          filter: {
            names: ["marincess crystal heart"],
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
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can banish this card from your GY, then target 1 Link-2 or higher \"Marincess\" monster you control; it can attack a number of times each Battle Phase this turn, up to its Link Rating, also your opponent takes no battle damage from attacks involving it this turn.",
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
          names: ["marincess"],
          kind: "monster",
          isLink: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Marincess Bubble Ring" });
