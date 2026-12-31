// GENERATED from 42544773.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(42544773, (c) => {
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can discard this card, then activate 1 of these effects; ● Add 1 \"Magistus\" monster from your Deck to your hand, except \"Spenta, the Magistus Sealer\".",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discardSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Halve the ATK of 1 monster your opponent controls until the end of this turn. Yo"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "scaleStat",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          key: "atk",
          factor: 0.5,
          dur: "end_turn",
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
      }
    },
  });
}, { name: "Spenta, the Magistus Sealer" });
