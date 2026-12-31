// GENERATED from 32013448.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(32013448, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "A \"Black Luster Soldier\" monster Ritual Summoned using this card gains these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Once per turn: You can target 1 monster your opponent controls; banish it.", "Once per turn: You can banish 1 random card from your opponent's hand face-down,"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "banish",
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
      if ((opt === 2)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "cards",
            who: "opponent",
            where: "hand",
            filter: {
              faceUp: false,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          faceDown: true,
        });
      }
    },
  });
  c.trigger({
    range: ["banished"],
    speed: 1,
    event: "banished",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is banished from your Graveyard: You can add 1 Ritual Monster from your Deck to your hand.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            kind: "monster",
            isRitual: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        reveal: true,
      });
    },
  });
}, { name: "Evening Twilight Knight" });
