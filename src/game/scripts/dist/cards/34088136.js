// GENERATED from 34088136.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op } from '../kit.js';

export default defineCard(34088136, (c) => {
  c.continuous({
    range: ["monster"],
    description: "If this card was Special Summoned by the effect of \"Ultimate Insect LV1\", while it remains on the field all of your opponent's monsters lose 300 ATK.",
    stat: {
      atk: -300,
    },
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && kit_matches({
        names: ["ultimate insect lv1"],
        race: "Insect",
        kind: "monster",
      }, t, g));
    },
  });
  c.trigger({
    range: ["monster", "hand"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    description: "During your Standby Phase, by sending this face-up card to the Graveyard, Special Summon 1 \"Ultimate Insect LV5\" from your hand or Deck.",
    condition: (g) => {
      return ((g.phase === "standby") && g.isMyTurn);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "hand"],
          filter: {
            names: ["ultimate insect lv5"],
            race: "Insect",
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
}, { name: "Ultimate Insect LV3" });
