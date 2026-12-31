// GENERATED from 96749437.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(96749437, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    description: "During your Main Phase: You can destroy, or banish, 1 card you control, then you can shuffle up to 2 cards from any GY(s) into the Deck.",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "both",
          where: "grave",
          filter: [],
          n: {
            min: 1,
            max: 2,
          },
        },
        pos: "shuffle",
      });
    },
  });
  c.ignition({
    range: ["hand", "grave"],
    description: "You can banish this card from your GY; Special Summon 1 \"DoomZ\" monster from your hand.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["doomz"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Ars Magna DoomZ" });
