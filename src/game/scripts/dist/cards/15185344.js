// GENERATED from 15185344.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(15185344, (c) => {
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_destroyed",
    mandatory: true,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card destroys a monster by battle: Place 1 Crown Counter on this card, then apply this effect based on the number of Crown Counters on this card.",
    condition: (g) => {
      return kit_self_ok(g, "by");
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["1: It gains 400 ATK.", "2: It gains 600 ATK.", "3: Return it to the Extra Deck, and if you do, draw 3 cards."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "stat",
          sel: {
            t: "event",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          atk: 400,
          dur: "end_turn",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "stat",
          sel: {
            t: "event",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          atk: 600,
          dur: "end_turn",
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "toDeck",
          sel: {
            t: "event",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          pos: "shuffle",
        });
        await kit_op(g, {
          op: "draw",
          n: 3,
          who: "me",
        });
      }
    },
  });
}, { name: "Crowned Siclavee" });
