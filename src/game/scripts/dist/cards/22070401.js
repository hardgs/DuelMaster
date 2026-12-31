// GENERATED from 22070401.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_matches, kit_op } from '../kit.js';

export default defineCard(22070401, (c) => {
  c.trigger({
    range: ["spell", "field"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during your Main Phase: You can place 1 Venemy Counter on each face-up monster your opponent controls.",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "counter",
        mode: "add",
        kind: "Venemy",
        n: 1,
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
            faceUp: true,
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
  c.continuous({
    range: ["spell", "field"],
    description: "All monsters on the field, except DARK Dragon monsters, lose 200 ATK for each Venemy Counter on the field.",
    stat: {
      atk: -200,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        race: "Dragon",
        attribute: "DARK",
        kind: "monster",
      }, t, g);
    },
  });
  c.continuous({
    range: ["monster"],
    description: "All monsters on the field, except DARK Dragon monsters, lose 200 ATK for each Venemy Counter on the field.",
    stat: {
      atk: -200,
    },
    appliesTo: (g, t) => {
      return kit_matches({
        race: "Dragon",
        attribute: "DARK",
        kind: "monster",
      }, t, g);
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
    description: "during your Main Phase: You can negate the effects of all face-up monsters your opponent currently controls, until the end of this turn.",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: {
            kind: "monster",
            faceUp: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "negated_effects",
        dur: "end_turn",
      });
    },
  });
}, { name: "Starving Venemy Lethal Dose Dragon" });
