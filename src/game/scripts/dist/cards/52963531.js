// GENERATED from 52963531.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_op } from '../kit.js';

export default defineCard(52963531, (c) => {
  c.ignition({
    range: ["spell", "field"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "when a Fusion Monster(s) is Special Summoned to your side of the field (except during the Damage Step): You can Special Summon 1 face-up \"Odd-Eyes\" Pendulum Monster from your Extra Deck.",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["extra", "deck"],
          filter: {
            names: ["odd-eyes"],
            kind: "monster",
            faceUp: true,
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
  c.trigger({
    range: ["monster"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During your Main Phase: You can Fusion Summon 1 Dragon-Type Fusion Monster from your Extra Deck, using monsters you control as Fusion Materials.",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "extraSummon",
        kind: "fusion",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            race: "Dragon",
            kind: "monster",
            isFusion: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        mats: {
          t: "cards",
          who: "me",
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
      });
    },
  });
}, { name: "Performapal Splashmammoth" });
