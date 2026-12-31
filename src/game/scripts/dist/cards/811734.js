// GENERATED from 811734.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op } from '../kit.js';

export default defineCard(811734, (c) => {
  c.trigger({
    range: ["set"],
    speed: 2,
    event: "attack_declared",
    mandatory: true,
    description: "When an opponent's monster declares an attack: Activate 1 of these effects; ● Banish 1 \"D/D/D\" monster from your Graveyard, and if you do, the attacking monster loses ATK equal to the banished monster's ATK.",
    condition: (g) => {
      return ((g.attack != null) && (g.attack.player !== g.player));
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Add 1 Level 4 or lower \"D/D\" Pendulum Monster from your Deck to your hand."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["d/d"],
              kind: "monster",
              levelMax: 4,
            },
            n: {
              min: 1,
              max: 1,
            },
          },
          reveal: true,
        });
      }
    },
  });
}, { name: "D/D/D Contract Change" });
