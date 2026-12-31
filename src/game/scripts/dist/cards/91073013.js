// GENERATED from 91073013.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_target } from '../kit.js';

export default defineCard(91073013, (c) => {
  c.quick({
    range: ["hand"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "During the Main Phase (Quick Effect): You can target 1 non-Dragon \"Vanquish Soul\" monster you control; return it to the hand, and if you do, Special Summon this card from your hand.",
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
          names: ["vanquish soul"],
          race: "Dragon",
          kind: "monster",
        },
      });
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toHand",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      if ((g.freeMonsterZones(g.player) > 0)) {
        g.specialSummon(g.card, {
          position: "attack",
        });
      }
    },
  });
  c.quick({
    range: ["hand"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "You can activate 1 of these effects, by revealing monster(s) in your hand with the listed Attribute(s); ● EARTH: This face-up card is unaffected by your opponent's activated effects this turn.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["EARTH, FIRE, & DARK: Destroy 1 other card on the field."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              excludeSelf: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
    },
  });
}, { name: "Vanquish Soul Caesar Valius" });
