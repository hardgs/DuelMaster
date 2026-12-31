// GENERATED from 24672164.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op, kit_target } from '../kit.js';

export default defineCard(24672164, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 300 ATK for each Fusion Material used for its Fusion Summon.",
    stat: {
      atk: (g, t) => {
        return (300 * len(kit_candidates({
          t: "cards",
          who: "both",
          where: "field",
          filter: [],
        }, g)));
      },
    },
  });
  c.continuous({
    range: ["monster"],
    description: "This card can make a second attack during each Battle Phase.",
    props: ["attack_twice"],
  });
  c.ignition({
    range: ["grave"],
    description: "If this Fusion Summoned card is sent to the Graveyard: You can target 1 \"Melodious\" monster in your Graveyard; add it to your hand.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["melodious"],
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Bloom Prima the Melodious Choir" });
