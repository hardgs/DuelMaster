// GENERATED from 26162470.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_matches, kit_op } from '../kit.js';

export default defineCard(26162470, (c) => {
  c.continuous({
    range: ["spell", "field"],
    description: "(This card is always treated as a card \"Fur Hire\".)\nMonsters \"Fur Hire\" you control gain 300 ATK for each monster \"Fur Hire\" you control with a different name.",
    stat: {
      atk: 300,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        names: ["fur hire"],
        kind: "monster",
      }, t, g));
    },
  });
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    description: "During your Main Phase: You can add 1 monster \"Fur Hire\" from your Deck to your hand, then discard 1 card. If a face-up monster(s) \"Fur Hire\" you control is destroyed by an opponent's card effect (except during the Damage Step): You can Special Summon 1 monster \"Fur Hire\" from your Deck.",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["fur hire"],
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
        op: "discard",
        n: 1,
        filter: [],
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["fur hire"],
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
}, { name: "Fandora, the Flying Fighting Furtress" });
