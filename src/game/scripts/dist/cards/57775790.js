// GENERATED from 57775790.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(57775790, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When this card is activated: You can Set 1 \"Fabled\" Spell/Trap from your Deck, except \"Fabled Realm's Revival\". Your opponent cannot activate cards or effects when you Synchro Summon a \"Fabled\" Synchro Monster.",
    operation: async (g) => {
      await kit_op(g, {
        op: "setCard",
        sel: {
          t: "search",
          who: "me",
          where: "deck",
          filter: {
            names: ["fabled"],
            kind: "spelltrap",
          },
          n: {
            min: 1,
            max: 1,
          },
        },
      });
      await kit_op(g, {
        op: "lock",
        who: "opponent",
        dur: "end_turn",
      });
      await kit_op(g, {
        op: "extraSummon",
        kind: "synchro",
        sel: {
          t: "search",
          who: "me",
          where: "extra",
          filter: {
            names: ["fabled"],
            kind: "monster",
            isSynchro: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        mats: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            kind: "monster",
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can discard 1 \"Fabled\" card, then activate 1 of these effects; ● Draw 1 card.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: {
          names: ["fabled"],
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Special Summon 1 \"Fabled\" monster from your GY or banishment."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: ["grave", "banished"],
            filter: {
              names: ["fabled"],
              kind: "monster",
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          pos: "attack",
        });
      }
    },
  });
}, { name: "Fabled Realm's Revival" });
