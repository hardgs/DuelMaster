// GENERATED from 63899465.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_matches, kit_op, kit_target } from '../kit.js';

export default defineCard(63899465, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "While your opponent controls a monster, all \"Rescue-ACE\" monsters you control gain 500 ATK/DEF.",
    stat: {
      atk: 500,
      def: 500,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && kit_matches({
        names: ["rescue-ace"],
        kind: "monster",
      }, t, g));
    },
  });
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During your Main Phase, you can Normal Summon 1 \"Rescue-ACE\" monster, in addition to your Normal Summon/Set. (You can only gain this effect once per turn.) Once per turn: You can target 4 of your \"Rescue-ACE\" cards that are banished and/or in your GY; shuffle them into the Deck, then draw 1 card.",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0);
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: ["grave", "banished"],
        who: "me",
        filter: {
          names: ["rescue-ace"],
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "shuffle",
      });
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "Rescue-ACE HQ" });
