// GENERATED from 65612454.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op } from '../kit.js';

export default defineCard(65612454, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "Equip only to a Thunder-Type monster. It gains 100 ATK for each Thunder-Type monster in your Graveyard.",
    stat: {
      atk: (g, t) => {
        return (100 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            race: "Thunder",
            kind: "monster",
          },
        }, g)));
      },
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    description: "You can send this face-up card from the field to the Graveyard to have 1 face-up Thunder-Type monster you control gain 1000 ATK.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "both",
          where: "field",
          filter: {
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "stat",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            race: "Thunder",
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        atk: 1000,
        dur: "end_turn",
      });
    },
  });
}, { name: "Wattcube" });
