// GENERATED from 3376703.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay, kit_pick, kit_self_ok } from '../kit.js';

export default defineCard(3376703, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can discard this card; this turn, your opponent cannot activate cards or effects when an \"Arcana Force\" monster(s) is Summoned to your field.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discardSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        dur: "end_turn",
      });
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "summoned",
    mandatory: true,
    description: "If this card is Summoned: Toss a coin.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      let $0;
      let opt = await g.selectOption(g.player, ["Heads: Special Summon 1 Level 4 or lower \"Arcana Force\" monster from your Deck w", "Tails: Special Summon 1 \"Arcana Force\" monster from your Deck to your opponent's"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: ["deck", "grave"],
            filter: {
              names: ["arcana force"],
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
      }
      if ((opt === 2)) {
        let pick = await kit_pick(g, {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["arcana force"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        }, "Choose a monster to Special Summon");
        $0 = pick;
        for (let $i4 = 0; $i4 < $0.length; $i4++) {
          const i = $i4 + 1; const h = $0[$i4];
          if ((g.freeMonsterZones(g.opponent) > 0)) {
            g.specialSummon(h, {
              player: g.opponent,
              position: "attack",
            });
          }
        }
      }
    },
  });
}, { name: "Arcana Force V - The Hierophant" });
