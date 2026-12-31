// GENERATED from 57232301.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(57232301, (c) => {
  c.trigger({
    range: ["monster", "spell", "field"],
    speed: 1,
    event: "banished",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If a card(s) is banished from the hand and/or field to activate a monster effect (except during the Damage Step): You can apply 1 of the following effects based on 1 of the card types banished.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Monster: Negate the effects of 1 face-up Spell/Trap on the field until the end o", "Spell: Draw 2 cards.", "Trap: Banish 1 monster on the field."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "addProp",
          sel: {
            t: "cards",
            who: "both",
            where: "spelltrap",
            filter: {
              kind: "spelltrap",
              faceUp: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          prop: "negated_effects",
          dur: "end_turn",
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "draw",
          n: 2,
          who: "me",
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "banish",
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
    description: "If this card is banished to activate a monster effect: You can add 1 of your other banished cards to your hand.",
    condition: (g) => {
      return kit_self_ok(g, "card");
    },
    operation: (g) => {
    },
  });
}, { name: "Shadow Severing Strike" });
