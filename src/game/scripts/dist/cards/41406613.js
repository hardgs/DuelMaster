// GENERATED from 41406613.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(41406613, (c) => {
  c.ignition({
    range: ["grave"],
    description: "You can Special Summon this card (from your GY) by returning 1 Level 7 or lower \"Dark World\" monster you control to the hand.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
  c.ignition({
    range: ["hand"],
    description: "If this card is discarded to the GY by card effect: You can add 1 Level 5 or higher \"Dark World\" monster from your Deck to your hand, except \"Reign-Beaux, Overking of Dark World\", then, if this card was discarded from your hand to your GY by an opponent's card effect, you can Special Summon 1 Level ",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["dark world"],
            kind: "monster",
            levelMin: 5,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "grave"],
          filter: {
            names: ["dark world"],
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
}, { name: "Reign-Beaux, Overking of Dark World" });
