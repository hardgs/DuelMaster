// GENERATED from 31533473.lua by tools/luajs - do not edit
import { defineCard } from '../../../scripting/define.js';
import { T } from '../../../scripting/lua-rt.js';
import { kit_op, kit_self_ok } from '../kit.js';

export default defineCard(31533473, (c) => {
  c.ignition({
    range: ["monster"],
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "2 monsters with the same Attribute but different Types\nIf your Tribute Summoned monster attacks a Defense Position monster, inflict double piercing battle damage to your opponent.",
    operation: async (g) => {
      await kit_op(g, {
        op: "tribute",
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
    },
  });
  c.trigger({
    range: ["grave"],
    speed: 1,
    event: "sent_to_grave",
    limit: {
      count: 1,
      per: "turn",
      scope: "name",
    },
    description: "If this card is Tributed: You can activate 1 of these effects (but you can only use each effect of \"Clown Crew Diabolo\" once per turn); ● Return all Fusion Monsters from the field and the GYs to the Extra Deck.",
    condition: (g) => {
      let $0;
      return (T($0 = kit_self_ok(g, "card")) ? (g.event.reason === "tribute") : $0);
    },
    operation: async (g) => {
      let opt = await g.selectOption(g.player, ["Set 1 \"Clown Crew\" Trap from your Deck."], "Choose an effect");
      if ((opt === 1)) {
        await kit_op(g, {
          op: "setCard",
          sel: {
            t: "search",
            who: "me",
            where: "deck",
            filter: {
              names: ["clown crew"],
              kind: "trap",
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
}, { name: "Clown Crew Diabolo" });
