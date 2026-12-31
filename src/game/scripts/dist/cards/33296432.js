// GENERATED from 33296432.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(33296432, (c) => {
  c.continuous({
    range: ["monster"],
    description: "Cannot be destroyed by battle with a monster Special Summoned from the Extra Deck.",
    props: ["indestructible_battle"],
  });
  c.trigger({
    range: ["monster", "spell", "field", "hand"],
    speed: 1,
    event: "special_summoned",
    description: "If a monster Special Summoned from the Extra Deck is on the field: You can Special Summon this card from your hand.",
    condition: (g) => {
      return (true && (g.freeMonsterZones(g.player) > 0));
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
    description: "If this card on the field is destroyed by battle or card effect: You can Special Summon 1 \"Dogmatika\" monster from your Deck, except \"Dogmatika Adin, the Enlightened\".",
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["dogmatika"],
            kind: "monster",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "attack",
      });
    },
  });
}, { name: "Dogmatika Adin, the Enlightened" });
