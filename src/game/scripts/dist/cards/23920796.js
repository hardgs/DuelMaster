// GENERATED from 23920796.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_op, kit_pick, kit_self_ok } from '../kit.js';

export default defineCard(23920796, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "flipped",
    mandatory: true,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "FLIP: If it is the Main Phase: Apply these effects in sequence.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      let $0;
      let opt = await g.selectOption(g.player, ["Banish the top 3 cards of your Deck, then Special Summon 1 of your banished mons", "Give control of this card to your opponent."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "cards",
            who: "me",
            where: "deck",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
        });
        let pick = await kit_pick(g, {
          t: "search",
          who: "me",
          where: "banished",
          filter: {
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
              position: "defense",
            });
          }
        }
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "control",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          who: "opponent",
        });
      }
    },
  });
  c.trigger({
    range: ["monster", "hand"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During your Main Phase: You can Special Summon this card from your hand to your opponent's field in face-down Defense Position.",
    condition: (g) => {
      let $0, $1;
      return (T($1 = (T($0 = ((g.isMyTurn != null && g.isMyTurn !== false) ? g.isMainPhase : g.isMyTurn)) ? g.isMyTurn : $0)) ? (g.freeMonsterZones(g.player) > 0) : $1);
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
}, { name: "Mimighoul Cerberus" });
