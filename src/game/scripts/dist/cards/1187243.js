// GENERATED from 1187243.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_target } from '../kit.js';

export default defineCard(1187243, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Equip only to a \"Gusto\" monster. The equipped monster cannot be destroyed by your opponent's card effects.",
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
          names: ["gusto"],
          kind: "monster",
        },
      });
    },
    operation: (g) => {
    },
  });
  c.activate({
    range: ["grave"],
    speed: 1,
    description: "You can banish this card from your GY and discard 1 WIND monster; add 1 \"Gusto\" Spell/Trap from your Deck to your hand. You can activate this effect based on the Level/Rank of the equipped monster; ● 4 or lower: Special Summon 1 \"Gusto\" monster from your Deck with a different Type than the equipped ",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: {
          attribute: "WIND",
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["5 or higher: Special Summon 1 Level 1 Tuner from your Deck."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              kind: "monster",
              level: 1,
              isTuner: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "attack",
        });
      }
    },
  });
}, { name: "Tailwind of Gusto" });
