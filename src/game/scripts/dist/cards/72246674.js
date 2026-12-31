// GENERATED from 72246674.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_matches, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(72246674, (c) => {
  c.continuous({
    range: ["monster"],
    description: "During your opponent's Battle Phase, \"Gladiator Beast\" monsters you control cannot be destroyed by battle or card effects.",
    props: ["indestructible_battle", "indestructible_effect"],
    appliesTo: (g, t) => {
      return ((t.controller === g.opponent) && kit_matches({
        names: ["gladiator beast"],
        race: "Beast",
        kind: "monster",
      }, t, g));
    },
  });
  c.trigger({
    range: ["monster", "hand"],
    speed: 1,
    event: "link_summoned",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is Link Summoned: You can Special Summon 1 Level 4 or lower \"Gladiator Beast\" monster from your hand or GY, or if your opponent controls a monster, you can Special Summon 1 \"Gladiator Beast\" monster from your Deck instead, also for the rest of this turn, you can only use \"Gladiator Beas",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["grave", "hand"],
          filter: {
            names: ["gladiator beast"],
            race: "Beast",
            kind: "monster",
            levelMax: 4,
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
}, { name: "Gladiator Beast Dareios" });
