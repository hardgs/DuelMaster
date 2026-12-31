// GENERATED from 69058960.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(69058960, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "While you control \"Number 31: Embodiment of Punishment\", this card gains these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["This card cannot be destroyed by battle or by card effects while it has Xyz Mate", "Your opponent takes any battle damage you would have taken from attacks on this "], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "addProp",
          sel: {
            t: "self",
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
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          prop: "indestructible_effect",
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Number 13: Embodiment of Crime" });
