// GENERATED from 92586237.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(92586237, (c) => {
  c.ignition({
    range: ["hand"],
    description: "You can send 1 other \"Bujin\" card from your hand to the GY; Special Summon this card from your hand.",
    condition: (g) => {
      return (g.freeMonsterZones(g.player) > 0);
    },
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "sendFrom",
        from: "hand",
        n: 1,
        filter: {
          names: ["bujin"],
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
    range: ["hand", "grave"],
    description: "You can activate 1 of these effects; ● Send 1 \"Bujin\" monster from your hand to the GY; add 1 \"Bujin\" monster with a different name from your GY to your hand.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Banish 1 \"Bujin\" monster from your GY; send 1 \"Bujin\" monster with a different n"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "cards",
            who: "me",
            where: "grave",
            filter: {
              names: ["bujin"],
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
        });
        await kit_op(g, {
          op: "toGrave",
          sel: {
            t: "cards",
            who: "me",
            where: "deck",
            filter: {
              names: ["bujin"],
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
}, { name: "Bujin Mahitotsu" });
