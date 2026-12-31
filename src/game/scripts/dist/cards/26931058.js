// GENERATED from 26931058.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(26931058, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Select and activate 1 of the following effects: ● Equip 1 Union Monster on your side of the field to an appropriate monster on your side of the field as an Equip Spell Card.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Unequip 1 of your equipped Union Monsters and Special Summon it to your side of "], "Choose an effect");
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
      }
    },
  });
}, { name: "Formation Union" });
