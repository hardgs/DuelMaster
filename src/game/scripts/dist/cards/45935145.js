// GENERATED from 45935145.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op } from '../kit.js';

export default defineCard(45935145, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Monsters you control gain 100 ATK/DEF for each card in your opponent's GY.",
    stat: {
      atk: 100,
      def: 100,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        kind: "monster",
      }, t, g));
    },
  });
  c.quick({
    range: ["monster"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can target 1 card in your opponent's GY and detach 1 or 2 materials from this card, then activate the appropriate effect; ● 1: Return it to the Deck.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["2: If the target is a monster, Special Summon it face-up, or in face-down Defens"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          pos: "attack",
        });
        await kit_op(g, {
          op: "setCard",
          sel: {
            t: "target",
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
}, { name: "Wollow, Founder of the Drudge Dragons" });
