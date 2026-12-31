// GENERATED from 51669847.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(51669847, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can reveal 1 \"Power Patron\" monster in your Extra Deck; banish (face-down) 1 card from your hand, then add to your hand or Special Summon, 1 monster from your Deck that mentions that revealed monster's name (except in its once-per-turn restriction clause). Monsters your opponent controls lose 10",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "me",
          where: "hand",
          filter: {
            faceUp: false,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        faceDown: true,
      });
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        atk: -100,
        dur: "end_turn",
      });
    },
  });
}, { name: "Plundered Power Patron Plane - Vidolia" });
