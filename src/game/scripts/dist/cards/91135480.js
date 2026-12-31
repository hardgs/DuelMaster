// GENERATED from 91135480.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(91135480, (c) => {
  c.quick({
    range: ["monster"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When your opponent activates a card or effect: You can detach up to 3 different types of materials from this card (Monster, Spell, and Trap), then apply the following effect(s) depending on what was detached, in sequence.",
    condition: (g) => {
      return ((g.chainLink != null) && (g.chainLink.player !== g.player));
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Monster: This card gains 400 ATK.", "Spell: Take control of 1 face-up monster your opponent controls until the End Ph", "Trap: Negate the effects of 1 Effect Monster on the field until the end of this "], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "stat",
          sel: {
            t: "self",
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
          op: "control",
          sel: {
            t: "cards",
            who: "opponent",
            where: "monster",
            filter: {
              kind: "monster",
              faceUp: true,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          who: "me",
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "addProp",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              kind: "monster",
              isEffect: true,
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
    },
  });
}, { name: "Time Thief Double Barrel" });
