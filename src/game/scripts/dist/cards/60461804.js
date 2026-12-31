// GENERATED from 60461804.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(60461804, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Monsters your opponent controls lose 200 ATK for each \"HERO\" card in your GY.",
    stat: {
      atk: -200,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && kit_matches({
        names: ["hero"],
        kind: "monster",
      }, t, g));
    },
  });
  c.quick({
    range: ["monster"],
    speed: 2,
    description: "You can destroy both 1 card you control and 1 card on the field.",
    operation: async (g) => {
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "battle_destroyed",
    description: "If this card is destroyed by battle or card effect: You can activate this effect; Special Summon 1 \"Destiny HERO\" monster from your GY during the Standby Phase of the next turn.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            names: ["destiny hero"],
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
}, { name: "Destiny HERO - Destroyer Phoenix Enforcer" });
