// GENERATED from 7714344.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_op } from '../kit.js';

export default defineCard(7714344, (c) => {
  c.trigger({
    range: ["monster", "hand"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during your Main Phase, if this card was Normal or Special Summoned this turn: You can Special Summon 1 Level 3 or lower \"Performapal\" monster from your hand in Attack Position.",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "hand",
          filter: {
            names: ["performapal"],
            kind: "monster",
            levelMax: 3,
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
  c.ignition({
    range: ["grave"],
    description: "During your opponent's turn: You can banish 1 \"Performapal\" monster, except \"Performapal Uni\", and this card from your Graveyard; the next time you would take battle damage this turn, you do not (this is a Quick Effect).",
    condition: (g) => {
      return !((g.isMyTurn != null && g.isMyTurn !== false));
    },
    operation: (g) => {
    },
  });
}, { name: "Performapal Uni" });
