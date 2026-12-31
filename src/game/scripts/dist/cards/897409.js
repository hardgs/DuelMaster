// GENERATED from 897409.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(897409, (c) => {
  c.activate({
    range: ["hand", "set"],
    speed: 1,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "When this card is activated: You can send 1 \"Photon\" or \"Galaxy\" card from your Deck to the GY. If \"Galaxy-Eyes Photon Dragon\" is Special Summoned to your field (except during the Damage Step): You can look at your opponent's Extra Deck, then you can apply 1 of these effects.",
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Banish 1 monster from it.", "Special Summon 1 \"Number\" monster from it to your field."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "banish",
          sel: {
            t: "cards",
            who: "both",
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
      }
      if ((opt === 2)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["number"],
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
}, { name: "Galaxy Hundred" });
