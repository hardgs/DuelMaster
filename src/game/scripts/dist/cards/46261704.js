// GENERATED from 46261704.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(46261704, (c) => {
  c.ignition({
    range: ["hand"],
    description: "(This card is always treated as a \"Galaxy\" card.)\nWhen an opponent's monster declares an attack: You can discard this card; Special Summon 1 \"Galaxy-Eyes Photon Dragon\" from your hand or Deck, then change the attack target to it, then you can attach this card from the GY to 1 Xyz Monster on the fiel",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discardSelf",
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      await kit_op(g, {
        op: "summon",
        sel: {
          t: "search",
          who: "me",
          where: ["deck", "hand"],
          filter: {
            names: ["galaxy-eyes photon dragon"],
            race: "Dragon",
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
  c.ignition({
    range: ["grave"],
    description: "If a \"Photon\" or \"Galaxy\" monster(s) you control would be destroyed by battle or an opponent's card effect, you can banish this card from your GY instead.",
    operation: async (g) => {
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
}, { name: "Galactikuriboh" });
