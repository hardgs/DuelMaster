// GENERATED from 74122412.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(74122412, (c) => {
  c.ignition({
    range: ["monster"],
    speed: 1,
    description: "You can Ritual Summon this card with any \"Nekroz\" Ritual Spell Card. Must be Ritual Summoned, without using any Level 7 monsters, and cannot be Special Summoned by other ways. You can only use each of these effects of \"Nekroz of Gungnir\" once per turn.\n● During either player's turn: You can discard ",
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "indestructible_battle",
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "indestructible_effect",
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: {
          names: ["nekroz"],
        },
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
    },
  });
}, { name: "Nekroz of Gungnir" });
