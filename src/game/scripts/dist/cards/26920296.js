// GENERATED from 26920296.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(26920296, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "This card can activate these effects depending on the monster card types on the field.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Fusion: Once per turn, if a monster(s) is sent from your hand or field to the GY", "Synchro: When a monster(s) is Normal or Special Summoned (except during the Dama", "Xyz: Once per turn, during your End Phase: Destroy the monster(s) on the field w"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "draw",
          n: 1,
          who: "me",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "level",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          delta: 1,
          dur: "end_turn",
        });
      }
      if ((opt === 3)) {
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
      }
    },
  });
}, { name: "Dreamland" });
