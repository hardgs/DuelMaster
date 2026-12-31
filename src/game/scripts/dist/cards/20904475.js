// GENERATED from 20904475.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(20904475, (c) => {
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can discard this card; add 1 \"Ryu-Ge Realm - Sea Spires\" from your Deck to your hand.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discardSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["ryu-ge realm - sea spires"],
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During your Main Phase, if 2 or more monsters were sent from the hand and/or Deck to the GY this turn, except \"Kairo Ryu-Ge Emva\": You can Special Summon this card from your GY.",
    condition: (g) => {
      let $0, $1;
      return (T($1 = (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0)) ? (g.freeMonsterZones(g.player) > 0) : $1);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can place 1 \"Ryu-Ge Realm - Sea Spires\" you control on the bottom of the Deck; banish your opponent's entire hand, and if you do, they draw the same number of cards.",
    operation: async (g) => {
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "cards",
          who: "opponent",
          where: "hand",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Kairo Ryu-Ge Emva" });
