// GENERATED from 25484449.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(25484449, (c) => {
  c.ignition({
    range: ["hand"],
    description: "When a \"Wind-Up\" monster is Normal or Special Summoned to your side of the field: You can Special Summon this card from your hand.",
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
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can activate 1 of these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Increase this card's Level by 1, until the End Phase.", "Reduce this card's Level by 1, until the End Phase."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "level",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          delta: 1,
          dur: "end_turn",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "level",
          sel: {
            t: "self",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          delta: -1,
          dur: "end_turn",
        });
      }
    },
  });
}, { name: "Wind-Up Shark" });
