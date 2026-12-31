// GENERATED from 9888196.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { len } from '../../../scripting/lua-rt.js';
import { kit_candidates, kit_op } from '../kit.js';

export default defineCard(9888196, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "if your opponent controls a face-up LIGHT monster(s), you can activate 1 of these effects: ● Select 1 Set card your opponent controls, and destroy it.",
    condition: (g) => {
      return (len(kit_candidates({
        t: "cards",
        who: "opponent",
        where: "field",
        filter: {
          kind: "monster",
        },
      }, g)) > 0);
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Send 1 card from your hand to the Graveyard to destroy all Spell/Trap Cards your", "Send all cards in your hand to the Graveyard to look at your opponent's hand and"], "Choose an effect");
      if ((opt === 1)) {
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
            filter: {
              kind: "spelltrap",
            },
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
          op: "toGrave",
          sel: {
            t: "cards",
            who: "me",
            where: "hand",
            filter: [],
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "cards",
            who: "both",
            where: "hand",
            filter: {
              attribute: "LIGHT",
              kind: "monster",
            },
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
        });
        await kit_op(g, {
          op: "damagePer",
          who: "opponent",
          sel: {
            t: "event",
            n: {
              min: 1,
              max: 99,
              all: true,
            },
          },
          stat: "atk",
          mult: 1,
        });
      }
    },
  });
}, { name: "Ally of Justice Decisive Armor" });
