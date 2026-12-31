// GENERATED from 29343734.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(29343734, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "fusion_summoned",
    mandatory: true,
    description: "When this card is Fusion Summoned: Shuffle all banished cards into the Deck(s).",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "banished",
          filter: [],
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
  c.continuous({
    range: ["monster"],
    description: "This card gains 300 ATK for each monster your opponent controls that shares an Attribute with this card.",
    stat: {
      atk: (g, t) => {
        return (300 * len(kit_candidates({
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
          },
        }, g)));
      },
    },
  });
}, { name: "Elemental HERO Electrum" });
