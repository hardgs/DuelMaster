// GENERATED from 17885118.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(17885118, (c) => {
  c.activate({
    range: ["set"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If you have 2 cards in your Pendulum Zone, apply this effect based on the difference between their current Pendulum Scales.",
    condition: (g) => {
      return ((g.spellTraps(g.player, (x) => {
        return x.typeIncludes("Pendulum");
      })[0] != null) && (g.spellTraps(g.player, (x) => {
        return x.typeIncludes("Pendulum");
      })[1] != null));
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["0: Destroy 2 Spells/Traps on the field.", "1 to 3: Add 1 Level 2, 3, or 4 Pendulum Monster from your Deck to your hand.", "4 to 6: Add 1 Level 5, 6, or 7 Pendulum Monster from your Deck to your hand.", "7+: Return up to 2 cards from your Pendulum Zone to the hand, then you can Speci"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              kind: "spelltrap",
            },
            n: {
              min: 2,
              max: 2,
            },
          },
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              kind: "monster",
              level: 2,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          reveal: true,
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              kind: "monster",
              level: 5,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          reveal: true,
        });
      }
      if ((opt === 4)) {
        await kit_op(g, {
          op: "toHand",
          sel: {
            t: "cards",
            who: "me",
            where: "field",
            filter: [],
            n: {
              min: 1,
              max: 2,
            },
          },
        });
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "hand",
            filter: {
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "attack",
        });
      }
    },
  });
}, { name: "Pendulum Scale" });
