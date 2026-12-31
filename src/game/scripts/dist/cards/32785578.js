// GENERATED from 32785578.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op, kit_target } from '../kit.js';

export default defineCard(32785578, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "attack_declared",
    description: "When a monster declares an attack, while you control a Fiend monster: Target 1 card on the field; negate the attack, and if you do, destroy that targeted card, then, you can Set 1 non-\"Labrynth\" Normal Trap from your hand or Deck.",
    condition: (g) => {
      return ((g.attack != null) && (len(kit_candidates({
        t: "cards",
        who: "me",
        where: "field",
        filter: {
          race: "Fiend",
          kind: "monster",
        },
      }, g)) > 0));
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "field",
        who: "both",
        filter: [],
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "negateAttack",
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "setCard",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["labrynth"],
            kind: "trap",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Farewelcome Labrynth" });
