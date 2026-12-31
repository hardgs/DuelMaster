// GENERATED from 73490417.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(73490417, (c) => {
  c.continuous({
    range: ["monster"],
    description: "While there are 2 cards in the Field Zones, your opponent cannot target this card with card effects.",
    props: ["cannot_be_targeted"],
  });
  c.ignition({
    range: ["hand", "grave"],
    description: "You can banish 1 LIGHT or DARK monster from your GY; Special Summon this card from your hand.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        from: "grave",
        n: 1,
        filter: {
          attribute: "LIGHT",
          kind: "monster",
        },
      }) === false)) {
        return false;
      }
      return true;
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
    range: ["grave"],
    description: "If this card in its owner's possession is destroyed by an opponent's card: You can shuffle up to 2 of your Field Spells from your GY or banishment into the Deck, then you can destroy up to that many cards your opponent controls.",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "me",
          where: "banished",
          filter: {
            isFieldSpell: true,
          },
          n: {
            min: 1,
            max: 2,
          },
        },
        pos: "shuffle",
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
}, { name: "Jungle Dweller" });
