// GENERATED from 16780318.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(16780318, (c) => {
  c.activate({
    range: ["grave"],
    speed: 1,
    description: "Return 1 Synchro Monster you control to the Extra Deck, and if you do, Special Summon 4 \"Flower Cardian\" monsters from your GY, then, draw 1 card and show it, then, if it is a \"Flower Cardian\" monster, you can Special Summon it, ignoring its Summoning conditions. Otherwise, destroy as many monsters ",
    operation: async (g) => {
      await kit_op(g, {
        op: "toDeck",
        sel: {
          t: "cards",
          who: "me",
          where: "monster",
          filter: {
            kind: "monster",
            isSynchro: true,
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
          where: "grave",
          filter: {
            names: ["flower cardian"],
            kind: "monster",
          },
          n: {
            min: 4,
            max: 4,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "draw",
        n: 1,
        who: "me",
      });
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "target",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
        pos: "attack",
      });
      await kit_op(g, {
        op: "destroy",
        sel: {
          t: "cards",
          who: "me",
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
    },
  });
  c.activate({
    range: ["grave"],
    speed: 1,
    description: "During the End Phase, if this card is in the GY because it was sent there by the effect of a \"Flower Cardian\" monster this turn while in your possession: You can add 1 Spell/Trap from your GY to your hand.",
    operation: async (g) => {
      await kit_op(g, {
        op: "add",
        sel: {
          t: "search",
          who: "me",
          where: "grave",
          filter: {
            kind: "spelltrap",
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
}, { name: "Super All In!" });
