// GENERATED from 8653757.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(8653757, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    description: "Take 1 \"Photon\" or \"Galaxy\" Continuous Spell/Trap from your Deck and either add it to your hand or place it face-up on your field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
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
  c.activate({
    range: ["set"],
    speed: 2,
    description: "If this Set card in its owner's control is destroyed by your opponent's card effect during your opponent's turn and you control \"Galaxy-Eyes Photon Dragon\" or an Xyz Monster that has it as material: You can activate this effect; it becomes the End Phase of this turn.",
    condition: (g) => {
      return !((g.isMyTurn != null && g.isMyTurn !== false));
    },
    operation: (g) => {
    },
  });
}, { name: "Photon Timestop" });
