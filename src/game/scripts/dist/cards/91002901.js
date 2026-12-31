// GENERATED from 91002901.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(91002901, (c) => {
  c.trigger({
    range: ["hand", "set"],
    speed: 1,
    event: "summoned",
    description: "When this card is activated: You can add 1 monster that mentions \"Assault Mode Activate\" from your Deck or GY to your hand. \"/Assault Mode\" monsters cannot be destroyed by battle or your opponent's card effects the turn they are Special Summoned. You can pay 2000 LP; once this turn, the Synchro Mons",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "grave"],
          filter: {
            names: ["assault mode activate"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "indestructible_battle",
        dur: "end_turn",
      });
    },
  });
}, { name: "Duel Evolution - Assault Zone" });
