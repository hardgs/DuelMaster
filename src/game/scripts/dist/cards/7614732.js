// GENERATED from 7614732.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(7614732, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "Fusion Summon 1 Fusion Monster from your Extra Deck, using 3 or more monsters from your hand or field as Fusion Material, and if you do, it gains these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["This card cannot be destroyed by card effects.", "If this card attacks a Defense Position monster, inflict piercing battle damage."], "Choose an effect");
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
          prop: "indestructible_effect",
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Greater Polymerization" });
