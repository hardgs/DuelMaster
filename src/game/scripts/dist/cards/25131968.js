// GENERATED from 25131968.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_op, kit_pick, kit_self_ok } from '../kit.js';

export default defineCard(25131968, (c) => {
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "battle_end",
    mandatory: true,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "at the end of the Battle Phase: Return this card from the field to the hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
  c.trigger({
    range: ["monster", "hand"],
    speed: 1,
    description: "During your Main Phase: You can Special Summon 1 \"Gen the Diamond Tiger\" from your hand or Deck to your opponent's field in Defense Position.",
    condition: (g) => {
      let $0;
      return (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0);
    },
    operation: async (g) => {
      let $0;
      let pick = await kit_pick(g, {
        t: "search",
        who: "me",
        where: ["deck", "hand"],
        filter: {
          names: ["gen the diamond tiger"],
          kind: "monster",
        },
        n: {
          min: 1,
          max: 1,
        },
      }, "Choose a monster to Special Summon");
      $0 = pick;
      for (let $i3 = 0; $i3 < $0.length; $i3++) {
        const i = $i3 + 1; const h = $0[$i3];
        if ((g.freeMonsterZones(g.opponent) > 0)) {
          g.specialSummon(h, {
            player: g.opponent,
            position: "defense",
          });
        }
      }
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    mandatory: true,
    description: "If this card is Special Summoned by the effect of \"Gen the Diamond Tiger\": Your opponent draws 2 cards, then they discard 1 card.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "draw",
        n: 2,
        who: "opponent",
      });
      await kit_op(g, {
        op: "discard",
        n: 1,
        filter: [],
      });
    },
  });
}, { name: "Ken the Warrior Dragon" });
