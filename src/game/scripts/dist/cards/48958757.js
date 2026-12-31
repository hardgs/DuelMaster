// GENERATED from 48958757.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(48958757, (c) => {
  c.quick({
    range: ["monster"],
    speed: 3,
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "if your opponent activates a monster effect (except during the Damage Step): You can activate the following effect depending on whose turn it is; ● Yours: Special Summon 1 \"Gladiator Beast\" monster from your Deck.",
    condition: (g) => {
      return ((((g.chainLink != null) && (g.chainLink.player !== g.player)) && (g.chainLink.card != null)) && g.chainLink.card.isMonster());
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Opponent's: Special Summon 1 Level 11 or lower \"Gladiator Beast\" monster from yo"], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "summon",
          sel: {
            t: "search",
            who: "me",
            where: ["extra", "deck"],
            filter: {
              names: ["gladiator beast"],
              race: "Beast",
              kind: "monster",
              levelMax: 11,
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
}, { name: "Gladiator Beast Claudius" });
