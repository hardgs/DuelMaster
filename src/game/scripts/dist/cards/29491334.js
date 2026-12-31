// GENERATED from 29491334.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_self_ok } from '../kit.js';

export default defineCard(29491334, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during the Standby Phase: You can Special Summon 1 \"DOG Fighter Token\" (Machine-Type/DARK/Level 6/ATK 2000/DEF 2400).",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "DOG Fighter",
        atk: 0,
        def: 0,
        level: 6,
        attribute: "DARK",
      });
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "battle_destroyed",
    description: "If this card is destroyed by battle or card effect and sent to the Graveyard: You can banish this card from your Graveyard; Special Summon 1 Level 5 or lower \"Kozmo\" monster from your Deck.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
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
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["kozmo"],
            kind: "monster",
            levelMax: 5,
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
}, { name: "Kozmo DOG Fighter" });
