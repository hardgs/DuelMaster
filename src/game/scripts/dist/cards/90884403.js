// GENERATED from 90884403.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op } from '../kit.js';

export default defineCard(90884403, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Cannot be destroyed by card effects.",
    props: ["indestructible_effect"],
  });
  c.continuous({
    range: ["monster"],
    description: "This card gains 1000 ATK for each monster on the field.",
    stat: {
      atk: (g, t) => {
        return (1000 * len(kit_candidates({
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
          },
        }, g)));
      },
    },
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during either player's Main Phase: You can Special Summon the same number of \"Utchatzimime Tokens\" (Fiend-Type/DARK/Level 1/ATK 0/DEF 0) on each player's field in Defense Position, so as to Summon as many as possible, also this card cannot attack for the rest of this turn.",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 1,
        name: "the same number of \"Utchatzimime Tokens",
        atk: 0,
        def: 0,
        level: 1,
        attribute: "DARK",
        pos: "defense",
      });
      await kit_op(g, {
        op: "addProp",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        prop: "cannot_attack",
        dur: "end_turn",
      });
    },
  });
}, { name: "Phantasmal Lord Ultimitl Bishbaalkin" });
