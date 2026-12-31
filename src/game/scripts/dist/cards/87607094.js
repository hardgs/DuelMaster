// GENERATED from 87607094.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(87607094, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 3,
    description: "When your opponent activates a Spell/Trap Card, while you control a \"Rokket\" or \"Borrel\" monster: Negate the activation, and if you do, Set that card face-down on your opponent's field, but it cannot be activated this turn. You can activate this card from your hand by paying half your LP.",
    operation: async (g) => {
      await kit_op(g, {
        op: "negate",
      });
      await kit_op(g, {
        op: "setCard",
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
}, { name: "Borrel Reboot" });
