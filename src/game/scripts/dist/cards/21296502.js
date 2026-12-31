// GENERATED from 21296502.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { kit_op, kit_pay } from '../kit.js';

export default defineCard(21296502, (c) => {
  c.continuous({
    range: ["monster"],
    description: "While you control \"Toon World\" and your opponent controls no Toon monsters, this card can attack your opponent directly.",
    props: ["direct_attack"],
  });
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "Once per turn: You can discard 1 \"Toon\" card, then activate 1 of these effects; ● Special Summon 1 Toon monster from your Deck, except \"Toon Dark Magician\", ignoring its Summoning conditions.",
    cost: async (g) => {
      if ((await kit_pay(g, {
        op: "discard",
        n: 1,
        filter: {
          names: ["toon"],
        },
      }) === false)) {
        return false;
      }
      return true;
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Add 1 \"Toon\" Spell/Trap from your Deck to your hand."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "add",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["toon"],
              kind: "spelltrap",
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
}, { name: "Toon Dark Magician" });
