// GENERATED from 45151304.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(45151304, (c) => {
  c.activate({
    range: ["grave"],
    speed: 2,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Ritual Summon 1 \"Zenet\" Ritual Monster from your hand or GY, by sending Normal Monster Cards with different names from your hand, Deck, and/or face-up field to the GY whose total Levels equal or exceed its Level, then you can equip 1 Normal Monster from your GY to it as an Equip Spell. If a Normal M",
    operation: async (g) => {
      await kit_op(g, {
        op: "extraSummon",
        kind: "ritual",
        sel: {
          t: "search",
          who: "me",
          where: ["grave", "hand"],
          filter: {
            names: ["zenet"],
            kind: "monster",
            isRitual: true,
          },
          n: {
            min: 1,
            max: 1,
          },
        },
        mats: {
          t: "cards",
          who: "me",
          where: ["deck", "grave", "hand", "monster"],
          filter: {
            kind: "monster",
            isNormal: true,
            faceUp: true,
          },
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
      await kit_op(g, {
        op: "banish",
        sel: {
          t: "self",
          n: {
            min: 1,
            max: 99,
            all: true,
          },
        },
      });
    },
  });
}, { name: "Amduat Zenet" });
