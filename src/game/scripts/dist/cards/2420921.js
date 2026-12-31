// GENERATED from 2420921.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op } from '../kit.js';

export default defineCard(2420921, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 300 ATK for each \"Lightsworn\" monster with a different name in your Graveyard.",
    stat: {
      atk: (g, t) => {
        return (300 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            names: ["lightsworn"],
            kind: "monster",
          },
        }, g)));
      },
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    description: "During each of your End Phases: Send the top 2 cards of your Deck to the Graveyard.",
    condition: (g) => {
      return ((g.phase === "end") && g.isMyTurn);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "mill",
        who: "me",
        n: 2,
      });
    },
  });
}, { name: "Shire, Lightsworn Spirit" });
