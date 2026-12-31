// GENERATED from 41924516.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(41924516, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    description: "If this card is Special Summoned: You can change all face-up monsters your opponent controls to face-down Defense Position.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "changePos",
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
        pos: "facedown",
      });
    },
  });
  c.continuous({
    range: ["monster"],
    description: "Illusion and Spellcaster Synchro Monsters you control gain 500 ATK, also if they attack a Defense Position monster, inflict double piercing battle damage to your opponent.",
    stat: {
      atk: 500,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.player) && kit_matches({
        race: "Spellcaster",
        kind: "monster",
        isSynchro: true,
      }, t, g));
    },
  });
}, { name: "Silvera, Wolf Tamer of the White Forest" });
