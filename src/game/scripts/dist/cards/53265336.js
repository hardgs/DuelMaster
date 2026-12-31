// GENERATED from 53265336.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(53265336, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can apply any of the following effects, in sequence, based on the number of \"Solfachord\" Pendulum Monster Cards you control with different names.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["3+: Return 1 card from your Pendulum Zone to the hand, and if you do, place 1 fa", "5+: Special Summon 1 \"Solfachord\" Pendulum Monster from your hand.", "7+: Destroy all face-up cards your opponent controls."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "toHand",
          sel: {
            t: "cards",
            who: "me",
            where: "field",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "hand",
            filter: {
              names: ["solfachord"],
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "attack",
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              faceUp: true,
            },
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
}, { name: "Solfachord Scale" });
