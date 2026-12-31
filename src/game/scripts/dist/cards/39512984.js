// GENERATED from 39512984.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_pay } from '../kit.js';

export default defineCard(39512984, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 100 ATK for each \"Gem-\" monster in your Graveyard.",
    stat: {
      atk: (g, t) => {
        return (100 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            names: ["gem-"],
            kind: "monster",
          },
        }, g)));
      },
    },
  });
  c.ignition({
    range: ["grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can banish 1 Level 7 or lower \"Gem-Knight\" Fusion Monster from your Graveyard; until the End Phase, this card's name becomes that monster's, and replace this effect with that monster's original effects.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        from: "grave",
        n: 1,
        filter: {
          names: ["gem-knight"],
          kind: "monster",
          levelMax: 7,
          isFusion: true,
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Gem-Knight Master Diamond" });
