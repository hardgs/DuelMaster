// GENERATED from 58604027.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op, kit_self_ok } from '../kit.js';

export default defineCard(58604027, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card gains 1000 ATK for each \"Forbidden One\" monster in your Graveyard.",
    stat: {
      atk: (g, t) => {
        return (1000 * len(kit_candidates({
          t: "cards",
          who: "me",
          where: "grave",
          filter: {
            names: ["forbidden one"],
            kind: "monster",
          },
        }, g)));
      },
    },
  });
  c.continuous({
    range: ["monster"],
    description: "Unaffected by other cards' effects.",
    props: ["indestructible_effect"],
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "phase_start",
    mandatory: true,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "during your End Phase: Add 1 \"Forbidden One\" monster from your Graveyard to your hand.",
    condition: (g) => {
      return ((g.phase === "end") && g.isMyTurn);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            names: ["forbidden one"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "battle_destroyed",
    description: "When this card is destroyed by battle and sent to the Graveyard: You can reveal any number of \"Forbidden One\" monsters in your hand, and if you do, draw 1 card for each.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
    },
  });
}, { name: "The Legendary Exodia Incarnate" });
