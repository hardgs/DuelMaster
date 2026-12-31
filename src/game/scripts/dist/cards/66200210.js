// GENERATED from 66200210.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(66200210, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When this card is flipped face-up: Special Summon 2 \"Mecha Phantom Beast Tokens\" (Machine-Type/WIND/Level 3/ATK 0/DEF 0).",
    operation: async (g) => {
      await kit_op(g, {
        op: "token",
        count: 2,
        name: "Mecha Phantom Beast Tokens",
        atk: 0,
        def: 0,
        level: 3,
        attribute: "WIND",
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "While you control a Token, this card cannot be destroyed by battle or card effects.",
    props: ["indestructible_battle", "indestructible_effect"],
  });
  c.ignition({
    range: ["grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can Tribute 1 Token, then target 1 \"Mecha Phantom Beast\" monster in your Graveyard; Special Summon that target.",
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "grave",
        who: "me",
        filter: {
          names: ["mecha phantom beast"],
          race: "Beast",
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Mecha Phantom Beast Hamstrat" });
