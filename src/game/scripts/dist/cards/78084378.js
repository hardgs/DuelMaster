// GENERATED from 78084378.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_pay, kit_target } from '../kit.js';

export default defineCard(78084378, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can Tribute 1 Cyberse monster; Spell/Trap Cards, and their effects, cannot be activated during the Battle Phase of this turn.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "tribute",
        n: 1,
        filter: {
          race: "Cyberse",
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
    },
  });
  c.ignition({
    range: ["grave"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this Fusion Summoned card is sent to your GY: You can target 1 \"Cynet Fusion\" and 1 Cyberse monster in your GY, except this card; add them to your hand.",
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
          names: ["cynet fusion"],
          race: "Cyberse",
          kind: "monster",
          isFusion: true,
          excludeSelf: true,
        },
      });
    },
    operation: (g) => {
    },
  });
}, { name: "Diplexer Chimera" });
