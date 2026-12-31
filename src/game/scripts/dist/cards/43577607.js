// GENERATED from 43577607.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(43577607, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "This card gains these effects, based on the number of different Attributes the \"Yang Zing\" monsters in your Graveyard have.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["2 or more: All \"Yang Zing\" monsters you control gain 500 ATK.", "3 or more: If a \"Yang Zing\" monster(s) you control would be destroyed by battle ", "4 or more: Your opponent cannot Set monsters. Change all face-up monsters your o", "5 or more: You can send this card to the Graveyard; destroy all cards on the fie"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "stat",
          sel: {
            t: "cards",
            who: "me",
            where: "monster",
            filter: {
              names: ["yang zing"],
              kind: "monster",
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          atk: 500,
          dur: "end_turn",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "toGrave",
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
      if ((opt === 3)) {
        await kit_op(g, {
          op: "changePos",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              kind: "monster",
              faceUp: true,
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          pos: "attack",
        });
      }
      if ((opt === 4)) {
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: [],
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
}, { name: "Yang Zing Prana" });
