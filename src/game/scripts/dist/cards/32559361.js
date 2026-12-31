// GENERATED from 32559361.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(32559361, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can inflict 300 damage to your opponent for each Xyz Material attached to this card.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Once per turn: You can detach any number of Xyz Materials from this card; inflic"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "damage",
          n: 800,
          who: "opponent",
        });
      }
    },
  });
}, { name: "Number C9: Chaos Dyson Sphere" });
