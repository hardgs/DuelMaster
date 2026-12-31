// GENERATED from 16898077.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(16898077, (c) => {
  c.ignition({
    range: ["hand"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn, you can send 1 card from your hand to the Graveyard to destroy 1 card your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toGrave",
        sel: {
          t: "cards",
          who: "me",
          where: "hand",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "opponent",
          where: "monster",
          filter: [],
          n: {
            min: 1,
            max: 1,
          },
        },
      });
    },
  });
  c.ignition({
    range: ["monster"],
    description: "Once during each of your opponent's turns, you can activate 1 of the following effects: ● When your opponent Normal Summons or Special Summons a monster, destroy it and inflict 800 damage to your opponent.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["When your opponent Sets a card, destroy it and inflict 800 damage to your oppone"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "target",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
      }
    },
  });
}, { name: "Flying Fortress SKY FIRE" });
