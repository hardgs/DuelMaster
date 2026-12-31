// GENERATED from 59983249.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(59983249, (c) => {
  c.activate({
    range: ["grave"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per Chain, if your opponent Special Summons a monster(s), and you control a Tribute Summoned monster (except during the Damage Step): You can banish 1 \"Monarch\" Spell/Trap from your GY, then activate 1 of these effects (but you can only use each effect of \"Monarchic Perfection\" once per turn); ",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "banishFrom",
        from: "grave",
        n: 1,
        filter: {
          names: ["monarch"],
          kind: "spelltrap",
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Destroy up to 2 Spells/Traps on the field.", "Discard 1 random card from your opponent's hand.", "Destroy 1 face-down card on the field.", "Place 1 card from the field on top of the Deck.", "Banish 1 card on the field."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              kind: "spelltrap",
            },
            n: {
              min: 1,
              max: 2,
            },
          },
        });
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "discard",
          n: 1,
          filter: [],
        });
      }
      if ((opt === 3)) {
        await kit_op(g, {
          op: "destroy",
          sel: {
            t: "cards",
            who: "both",
            where: "monster",
            filter: {
              faceUp: false,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
      if ((opt === 4)) {
        await kit_op(g, {
          op: "toDeck",
          sel: {
            t: "cards",
            who: "both",
            where: "field",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "top",
        });
      }
      if ((opt === 5)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "cards",
            who: "both",
            where: "field",
            filter: [],
            n: {
              min: 1,
              max: 1,
            },
          },
        });
      }
    },
  });
}, { name: "Monarchic Perfection" });
