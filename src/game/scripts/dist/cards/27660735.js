// GENERATED from 27660735.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay } from '../kit.js';

export default defineCard(27660735, (c) => {
  c.ignition({
    range: ["grave"],
    description: "During your opponent's turn: You can banish this card from your Graveyard; negate the next attack this turn from a monster your opponent controls (this is a Quick Effect).",
    condition: (g) => {
      return !((g.isMyTurn != null && g.isMyTurn !== false));
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
}, { name: "Speedroid Tri-Eyed Dice" });
