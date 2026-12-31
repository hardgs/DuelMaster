// GENERATED from 16893370.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok, kit_target } from '../kit.js';

export default defineCard(16893370, (c) => {
  c.ignition({
    range: ["hand"],
    description: "If this card is in your hand: You can target 1 monster you control; place it on the bottom of the Deck, and if you do, Special Summon this card.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    target: async (g) => {
      return await kit_target(g, {
        t: "target",
        n: {
          min: 1,
          max: 1,
        },
        where: "monster",
        who: "me",
        filter: {
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "bottom",
      });
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "special_summoned",
    description: "If this card is Special Summoned: You can activate 1 of these effects; ● Add 1 \"Dreaming Nemleria\" from your Deck to your face-up Extra Deck.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Change 1 other face-up monster on the field to face-down Defense Position."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "changePos",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              kind: "monster",
              faceUp: true,
              excludeSelf: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "facedown",
        });
      }
    },
  });
}, { name: "Dreaming Reality of Nemleria, Realized" });
