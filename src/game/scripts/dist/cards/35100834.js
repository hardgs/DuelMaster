// GENERATED from 35100834.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(35100834, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 2,
    description: "Special Summon this card as an Effect Monster (Machine/EARTH/Level 4/ATK 0/DEF 2000), then, you can equip 1 Level 4 Machine \"Gadget\" monster from your hand or Deck to this card. (This card is also still a Trap.) If Summoned this way, this card gains ATK equal to double the ATK of the monster equippe",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: async (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
      await kit_op(g, {
        op: "scaleStat",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        key: "atk",
        factor: 2,
        dur: "permanent",
      });
    },
  });
}, { name: "Powerhold the Moving Battery" });
