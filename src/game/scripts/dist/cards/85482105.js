// GENERATED from 85482105.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_op, kit_pay, kit_self_ok } from '../kit.js';

export default defineCard(85482105, (c) => {
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is in your hand: You can send 1 \"Speedroid\" card from your Deck to the GY, except \"Speedroid Darumaknocker\"; Special Summon this card, also you cannot Special Summon for the rest of this turn, except WIND monsters.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendFrom",
        from: "field",
        n: 1,
        filter: {
          names: ["speedroid"],
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: (g) => {
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "sent_to_grave",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is sent from the field to the GY: You can add 1 \"Speedroid\" Spell/Trap from your Deck to your hand, then if you control a \"Clear Wing\" monster, you can destroy 1 monster on the field.",
    condition: (g) => {
      let $0, $1, $2;
      return (T($2 = (T($1 = (T($0 = kit_self_ok(g, "card")) ? (g.event.from !== "hand") : $0)) ? (g.event.from !== "deck") : $1)) ? (g.event.from !== "extra") : $2);
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["speedroid"],
            kind: "spelltrap",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "both",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
}, { name: "Speedroid Darumaknocker" });
