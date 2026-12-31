// GENERATED from 67752972.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(67752972, (c) => {
  c.continuous({
    range: ["monster"],
    description: "This card can attack directly.",
    props: ["direct_attack"],
  });
  c.trigger({
    range: ["monster"],
    speed: 1,
    event: "battle_end",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When this card inflicts battle damage to your opponent by a direct attack: You can shuffle both 1 \"Watt\" Tuner from your GY and 1 face-up non-Tuner Thunder monster you control into the Deck, and if you do, Special Summon 1 \"Watt\" Synchro Monster from your Extra Deck, except \"Wattkyuki\".",
    condition: (g) => {
      return ((g.event.attacker != null) && (g.event.attacker.uid === g.card.uid));
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            names: ["watt"],
            race: "Thunder",
            kind: "monster",
            nonTuner: true,
            faceUp: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        pos: "shuffle",
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["extra", "deck"],
          filter: {
            names: ["watt"],
            kind: "monster",
            isSynchro: true,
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
}, { name: "Wattkyuki" });
